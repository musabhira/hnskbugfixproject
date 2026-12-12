import { serve } from "https://deno.land/std@0.177.0/http/server.ts"
import { createClient } from "https://esm.sh/@supabase/supabase-js@2"
import * as jose from "https://deno.land/x/jose@v4.14.4/index.ts"

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

const UUID_REGEX = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const payload = await req.json()
    const { record, table, action } = payload

    const supabase = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''
    )

    // List of { userId?, token } so we can clean up dead tokens automatically
    let targets: Array<{ userId?: string; token: string }> = []
    let title = "New Message"
    let body = ""
    let data: Record<string, string> = {}

    if (action === 'broadcast' || table === 'broadcast') {
      // Global Broadcast to all registered users
      title = payload.title || "POKET MATES Announcement 🏛️"
      body = payload.body || "New updates are waiting for you in Pocket Mates!"
      data = {
        type: 'broadcast',
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
        ...stringifyData(payload.data),
      }

      const { data: profiles } = await supabase
        .from('profile')
        .select('user_id, fcm_token')
        .not('fcm_token', 'is', null)
        .neq('fcm_token', '')

      targets = dedupeTargets(profiles || [])
    } else if (action === 'mate_event') {
      // 🤝 Mate request / accepted push. Anti-spam: the caller must be the sender
      // (verified from the JWT) AND a matching, recent `notifications` row must exist.
      const event = payload.event === 'accepted' ? 'accepted' : 'request'
      const senderId = String(payload.sender_id ?? '')
      const receiverId = String(payload.receiver_id ?? '')
      const forbid = (msg: string, status = 403) =>
        new Response(JSON.stringify({ error: msg }), {
          status,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })

      if (!UUID_REGEX.test(senderId) || !UUID_REGEX.test(receiverId) || senderId === receiverId) {
        return forbid('invalid sender/receiver', 400)
      }
      const jwt = (req.headers.get('Authorization') ?? '').replace(/^Bearer\s+/i, '')
      const { data: caller } = await supabase.auth.getUser(jwt)
      if (!caller?.user || caller.user.id !== senderId) {
        return forbid('caller is not the sender')
      }

      const notifType = event === 'accepted' ? 'mate_accepted' : 'mate_request'
      const since = new Date(Date.now() - 10 * 60 * 1000).toISOString()
      const { data: row } = await supabase
        .from('notifications')
        .select('id')
        .eq('user_id', receiverId)
        .eq('sender_id', senderId)
        .eq('type', notifType)
        .gte('created_at', since)
        .limit(1)
        .maybeSingle()
      if (!row) return forbid('no matching recent notification')

      const { data: sender } = await supabase
        .from('profile')
        .select('name')
        .eq('user_id', senderId)
        .maybeSingle()
      const senderName = (sender?.name || '').trim() || 'Someone'

      const { data: profile } = await supabase
        .from('profile')
        .select('user_id, fcm_token')
        .eq('user_id', receiverId)
        .maybeSingle()
      if (profile?.fcm_token && profile.fcm_token.length > 10) {
        targets.push({ userId: profile.user_id, token: profile.fcm_token })
      }

      if (event === 'accepted') {
        title = 'Mate request accepted 🎉'
        body = `${senderName} accepted your Mate request! Say Hi 👋`
      } else {
        title = 'New Mate request'
        body = `${senderName} sent you a Mate request 🤝`
      }
      data = {
        type: notifType,
        sender_id: senderId,
        sender_name: senderName,
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
      }
    } else if (action === 'individual' || table === 'individual' || action === 'robot_proactive') {
      // Individual User Direct Notification (Admin or Proactive Robot)
      const targetUserId = payload.user_id || record?.user_id
      title = payload.title || "POKET Notification 🔔"
      body = payload.body || "You have a new update in Pocket Mates!"
      data = {
        type: action === 'robot_proactive' ? 'robot_proactive' : 'individual_alert',
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
        ...stringifyData(payload.data),
      }

      if (targetUserId && UUID_REGEX.test(targetUserId)) {
        const { data: profile } = await supabase
          .from('profile')
          .select('user_id, fcm_token')
          .eq('user_id', targetUserId)
          .maybeSingle()

        if (profile?.fcm_token && profile.fcm_token.length > 10) {
          targets.push({ userId: profile.user_id, token: profile.fcm_token })
        }
      }
    } else if (table === 'messages' && record) {
      // 1-on-1 Direct Message
      const receiverId = record.receiver_id
      const senderId = record.sender_id

      if (receiverId && UUID_REGEX.test(receiverId)) {
        const { data: profile } = await supabase
          .from('profile')
          .select('user_id, fcm_token')
          .eq('user_id', receiverId)
          .maybeSingle()

        if (profile?.fcm_token && profile.fcm_token.length > 10) {
          targets.push({ userId: profile.user_id, token: profile.fcm_token })
        }
      }

      let senderName = record.sender_name || payload.sender_name || ''
      if (!senderName && senderId && UUID_REGEX.test(senderId)) {
        const { data: sender } = await supabase
          .from('profile')
          .select('name')
          .eq('user_id', senderId)
          .maybeSingle()
        senderName = sender?.name || ''
      }

      title = senderName || "New Message"
      body = record.content || record.message_text || "You received a new message"
      data = {
        type: 'chat',
        sender_id: String(senderId ?? ''),
        sender_name: String(title),
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
      }
    } else if (table === 'group_messages' && record) {
      // Group Message (including English Hub Human & Robot messages)
      const groupId = record.group_id
      const senderId = record.sender_id ? String(record.sender_id) : ''
      const isRobot =
        payload.is_robot === true ||
        record.metadata?.is_robot === true ||
        senderId.startsWith('robot_') ||
        !UUID_REGEX.test(senderId)

      const { data: group } = await supabase
        .from('groups')
        .select('name')
        .eq('id', groupId)
        .maybeSingle()

      // Step 1: Fetch active member user_ids (do NOT join profile:user_id because FK points to users.id)
      const { data: members } = await supabase
        .from('group_members')
        .select('user_id')
        .eq('group_id', groupId)
        .eq('is_active', true)

      const memberUserIds = Array.from(
        new Set(
          (members || [])
            .map((m: any) => m.user_id)
            .filter((uid: any) => !!uid && uid !== senderId && UUID_REGEX.test(String(uid)))
        )
      ) as string[]

      // Step 2: Fetch FCM tokens from profile table for those user_ids
      if (memberUserIds.length > 0) {
        const { data: profiles } = await supabase
          .from('profile')
          .select('user_id, fcm_token')
          .in('user_id', memberUserIds)
          .not('fcm_token', 'is', null)
          .neq('fcm_token', '')

        targets = dedupeTargets(profiles || [])
      }

      let senderName =
        payload.sender_name ||
        record.sender_name ||
        record.metadata?.robot_name ||
        record.metadata?.sender_name ||
        ''

      if (!senderName && senderId && UUID_REGEX.test(senderId)) {
        const { data: sender } = await supabase
          .from('profile')
          .select('name')
          .eq('user_id', senderId)
          .maybeSingle()
        senderName = sender?.name || ''
      }

      const groupName = payload.group_name || group?.name || 'English Hub'
      const displaySender = senderName || (isRobot ? 'AI Mate' : 'Learner')
      title = groupName
      body = `${isRobot ? '🤖 ' : ''}${displaySender}: ${record.message_text || "New message"}`
      data = {
        type: 'group_chat',
        group_id: String(groupId),
        group_name: String(groupName),
        sender_id: senderId,
        is_robot: isRobot ? 'true' : 'false',
        click_action: 'FLUTTER_NOTIFICATION_CLICK',
      }
    } else {
      if (!record && !action) {
        return new Response(JSON.stringify({ error: 'No record or action provided' }), {
          status: 400,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        })
      }
    }

    if (targets.length === 0) {
      return new Response(
        JSON.stringify({ success: true, sentCount: 0, successCount: 0, message: 'No tokens to send' }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      )
    }

    // Load Firebase Service Account
    let serviceAccount: any
    try {
      const serviceAccountContent = await Deno.readTextFile('./firebase-auth.json')
      serviceAccount = JSON.parse(serviceAccountContent)
    } catch (_) {
      const envContent = Deno.env.get('FIREBASE_SERVICE_ACCOUNT')
      if (envContent) {
        serviceAccount = JSON.parse(envContent)
      }
    }

    if (!serviceAccount || !serviceAccount.project_id) {
      return new Response(
        JSON.stringify({ error: 'FIREBASE_SERVICE_ACCOUNT / firebase-auth.json not set or invalid' }),
        {
          status: 500,
          headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        }
      )
    }

    const accessToken = await getGoogleAccessToken(serviceAccount)

    // Send in batches of 25 to avoid overwhelming Deno/FCM sockets
    let successCount = 0
    let failureCount = 0
    const deadUserIds: string[] = []
    const errorsSample: any[] = []

    const batchSize = 25
    for (let i = 0; i < targets.length; i += batchSize) {
      const batch = targets.slice(i, i + batchSize)
      const batchResults = await Promise.all(
        batch.map(async (target) => {
          const res = await sendFCM(
            serviceAccount.project_id,
            accessToken,
            target.token,
            title,
            body,
            data
          )
          if (res?.name) {
            successCount++
          } else {
            failureCount++
            const errCode =
              res?.error?.details?.[0]?.errorCode ||
              res?.error?.status ||
              ''
            if (
              errCode === 'UNREGISTERED' ||
              errCode === 'INVALID_ARGUMENT' ||
              res?.error?.message?.includes('Requested entity was not found')
            ) {
              if (target.userId) deadUserIds.push(target.userId)
            }
            if (errorsSample.length < 5) {
              errorsSample.push(res?.error || res)
            }
          }
          return res
        })
      )
      void batchResults
    }

    // Automatically clear dead/unregistered tokens from profile so DB stays clean
    if (deadUserIds.length > 0) {
      try {
        await supabase
          .from('profile')
          .update({ fcm_token: null })
          .in('user_id', Array.from(new Set(deadUserIds)))
      } catch (_) {}
    }

    return new Response(
      JSON.stringify({
        success: true,
        sentCount: targets.length,
        successCount,
        failureCount,
        cleanedDeadTokens: deadUserIds.length,
        errorsSample,
      }),
      {
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      }
    )
  } catch (err: any) {
    console.error(err)
    return new Response(JSON.stringify({ error: err.message }), {
      status: 500,
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    })
  }
})

function dedupeTargets(rows: any[]): Array<{ userId?: string; token: string }> {
  const seen = new Set<string>()
  const out: Array<{ userId?: string; token: string }> = []
  for (const r of rows) {
    const t = typeof r.fcm_token === 'string' ? r.fcm_token.trim() : ''
    if (t.length > 10 && !seen.has(t)) {
      seen.add(t)
      out.push({ userId: r.user_id, token: t })
    }
  }
  return out
}

function stringifyData(obj: any): Record<string, string> {
  const out: Record<string, string> = {}
  if (!obj || typeof obj !== 'object') return out
  for (const [k, v] of Object.entries(obj)) {
    if (v !== undefined && v !== null) {
      out[k] = String(v)
    }
  }
  return out
}

async function getGoogleAccessToken(serviceAccount: any) {
  const jwt = await new jose.SignJWT({
    iss: serviceAccount.client_email,
    sub: serviceAccount.client_email,
    aud: "https://oauth2.googleapis.com/token",
    iat: Math.floor(Date.now() / 1000),
    exp: Math.floor(Date.now() / 1000) + 3600,
    scope: "https://www.googleapis.com/auth/cloud-platform",
  })
    .setProtectedHeader({ alg: "RS256" })
    .sign(await jose.importPKCS8(serviceAccount.private_key, "RS256"))

  const res = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion: jwt,
    }),
  })
  const data = await res.json()
  return data.access_token
}

async function sendFCM(
  projectId: string,
  accessToken: string,
  token: string,
  title: string,
  body: string,
  data: Record<string, string>
) {
  const res = await fetch(
    `https://fcm.googleapis.com/v1/projects/${projectId}/messages:send`,
    {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${accessToken}`,
      },
      body: JSON.stringify({
        message: {
          token: token,
          notification: { title, body },
          data: data,
          android: {
            priority: 'high',
            notification: {
              sound: 'default',
              channel_id: 'high_importance_channel'
            }
          },
          apns: {
            payload: {
              aps: {
                sound: 'default',
                badge: 1
              }
            }
          }
        },
      }),
    }
  )
  return res.json()
}
