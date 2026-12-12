// Returns short-lived Cloudflare TURN credentials for the random voice call feature.
//
// Secrets (supabase secrets set ...):
//   CLOUDFLARE_TURN_TOKEN_ID   - TURN key id
//   CLOUDFLARE_TURN_API_TOKEN  - TURN key API token
//
// The caller must be signed in (verify_jwt) AND voice calls must currently be
// allowed server-side (admin flag ON, monthly Cloudflare cap not reached).
import { createClient } from "npm:@supabase/supabase-js@2";

const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const GOOGLE_STUN_FALLBACK = [
  { urls: ["stun:stun.l.google.com:19302", "stun:stun1.l.google.com:19302"] },
];

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS, "Content-Type": "application/json" },
  });
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: CORS });

  const authHeader = req.headers.get("Authorization");
  if (!authHeader) return json({ error: "unauthorized" }, 401);

  // Server-side gate: respects the Admin Panel switch + monthly cap.
  try {
    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_ANON_KEY")!,
      { global: { headers: { Authorization: authHeader } } },
    );
    const { data, error } = await supabase.rpc("voice_can_request_turn");
    if (error) return json({ error: "unauthorized" }, 401);
    if (data !== true) {
      return json({ error: "voice_calls_unavailable", iceServers: [] }, 403);
    }
  } catch (_) {
    return json({ error: "gate_failed" }, 500);
  }

  const tokenId = Deno.env.get("CLOUDFLARE_TURN_TOKEN_ID");
  const apiToken = Deno.env.get("CLOUDFLARE_TURN_API_TOKEN");
  if (!tokenId || !apiToken) {
    console.error("Cloudflare TURN secrets are not configured");
    return json({ iceServers: GOOGLE_STUN_FALLBACK, fallback: true });
  }

  try {
    const res = await fetch(
      `https://rtc.live.cloudflare.com/v1/turn/keys/${tokenId}/credentials/generate-ice-servers`,
      {
        method: "POST",
        headers: {
          Authorization: `Bearer ${apiToken}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({ ttl: 86400 }),
        signal: AbortSignal.timeout(6000),
      },
    );
    if (!res.ok) throw new Error(`cloudflare ${res.status}`);

    const payload = await res.json();
    // Cloudflare returns { iceServers: [{urls:[stun...]}, {urls:[turn...,turns...], username, credential}] }
    const iceServers = Array.isArray(payload?.iceServers)
      ? payload.iceServers
      : null;
    if (!iceServers || iceServers.length === 0) {
      throw new Error("empty iceServers");
    }
    return json({ iceServers, ttl: 86400 });
  } catch (e) {
    console.error("TURN credential fetch failed:", e);
    return json({ iceServers: GOOGLE_STUN_FALLBACK, fallback: true });
  }
});
