package com.poketmates.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.MediaMetadata
import android.media.session.MediaSession
import android.media.session.PlaybackState
import android.os.Build
import io.flutter.plugin.common.MethodChannel

class PocketMediaSessionHelper(
    private val context: Context,
    private val channel: MethodChannel
) {
    companion object {
        private const val CHANNEL_ID = "poketmates_audio_learning"
        private const val NOTIFICATION_ID = 90421
        private const val ACTION_PLAY = "com.poketmates.app.AUDIO_PLAY"
        private const val ACTION_PAUSE = "com.poketmates.app.AUDIO_PAUSE"
        private const val ACTION_NEXT = "com.poketmates.app.AUDIO_NEXT"
        private const val ACTION_PREV = "com.poketmates.app.AUDIO_PREV"
        private const val ACTION_STOP = "com.poketmates.app.AUDIO_STOP"
    }

    private val notificationManager =
        context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
    private var mediaSession: MediaSession? = null
    private var receiverRegistered = false

    private val mediaActionReceiver = object : BroadcastReceiver() {
        override fun onReceive(ctx: Context?, intent: Intent?) {
            when (intent?.action) {
                ACTION_PLAY -> channel.invokeMethod("onPlay", null)
                ACTION_PAUSE -> channel.invokeMethod("onPause", null)
                ACTION_NEXT -> channel.invokeMethod("onNext", null)
                ACTION_PREV -> channel.invokeMethod("onPrevious", null)
                ACTION_STOP -> channel.invokeMethod("onStop", null)
            }
        }
    }

    private fun ensureInitialized() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val existing = notificationManager.getNotificationChannel(CHANNEL_ID)
            if (existing == null) {
                val ch = NotificationChannel(
                    CHANNEL_ID,
                    "PoketMates Audio Learning",
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = "Background Spotify-style audio lessons"
                    setShowBadge(false)
                }
                notificationManager.createNotificationChannel(ch)
            }
        }

        if (mediaSession == null) {
            mediaSession = MediaSession(context, "PoketMatesAudioSession").apply {
                setCallback(object : MediaSession.Callback() {
                    override fun onPlay() {
                        channel.invokeMethod("onPlay", null)
                    }

                    override fun onPause() {
                        channel.invokeMethod("onPause", null)
                    }

                    override fun onSkipToNext() {
                        channel.invokeMethod("onNext", null)
                    }

                    override fun onSkipToPrevious() {
                        channel.invokeMethod("onPrevious", null)
                    }

                    override fun onStop() {
                        channel.invokeMethod("onStop", null)
                    }
                })
                isActive = true
            }
        }

        if (!receiverRegistered) {
            val filter = IntentFilter().apply {
                addAction(ACTION_PLAY)
                addAction(ACTION_PAUSE)
                addAction(ACTION_NEXT)
                addAction(ACTION_PREV)
                addAction(ACTION_STOP)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                context.registerReceiver(mediaActionReceiver, filter, Context.RECEIVER_NOT_EXPORTED)
            } else {
                @Suppress("DEPRECATION")
                context.registerReceiver(mediaActionReceiver, filter)
            }
            receiverRegistered = true
        }
    }

    fun updateMediaState(title: String, artist: String, isPlaying: Boolean) {
        ensureInitialized()

        val session = mediaSession ?: return
        session.setMetadata(
            MediaMetadata.Builder()
                .putString(MediaMetadata.METADATA_KEY_TITLE, title)
                .putString(MediaMetadata.METADATA_KEY_ARTIST, artist)
                .build()
        )
        val stateCode = if (isPlaying) PlaybackState.STATE_PLAYING else PlaybackState.STATE_PAUSED
        val actions = PlaybackState.ACTION_PLAY or
            PlaybackState.ACTION_PAUSE or
            PlaybackState.ACTION_PLAY_PAUSE or
            PlaybackState.ACTION_SKIP_TO_NEXT or
            PlaybackState.ACTION_SKIP_TO_PREVIOUS or
            PlaybackState.ACTION_STOP

        session.setPlaybackState(
            PlaybackState.Builder()
                .setActions(actions)
                .setState(stateCode, PlaybackState.PLAYBACK_POSITION_UNKNOWN, 1.0f)
                .build()
        )

        val launchIntent = context.packageManager.getLaunchIntentForPackage(context.packageName)
        val contentPending = PendingIntent.getActivity(
            context,
            0,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )

        val prevPending = actionPendingIntent(ACTION_PREV, 1)
        val toggleAction = if (isPlaying) ACTION_PAUSE else ACTION_PLAY
        val togglePending = actionPendingIntent(toggleAction, 2)
        val nextPending = actionPendingIntent(ACTION_NEXT, 3)

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(context, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(context)
        }

        val toggleIcon = if (isPlaying) {
            android.R.drawable.ic_media_pause
        } else {
            android.R.drawable.ic_media_play
        }
        val toggleTitle = if (isPlaying) "Pause" else "Play"

        builder
            .setSmallIcon(R.mipmap.launcher_icon)
            .setContentTitle(title)
            .setContentText(artist)
            .setSubText("PoketMates Played")
            .setContentIntent(contentPending)
            .setOngoing(isPlaying)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .addAction(
                Notification.Action.Builder(
                    android.R.drawable.ic_media_previous,
                    "Previous",
                    prevPending
                ).build()
            )
            .addAction(
                Notification.Action.Builder(
                    toggleIcon,
                    toggleTitle,
                    togglePending
                ).build()
            )
            .addAction(
                Notification.Action.Builder(
                    android.R.drawable.ic_media_next,
                    "Next",
                    nextPending
                ).build()
            )
            .setStyle(
                Notification.MediaStyle()
                    .setMediaSession(session.sessionToken)
                    .setShowActionsInCompactView(0, 1, 2)
            )

        notificationManager.notify(NOTIFICATION_ID, builder.build())
    }

    fun stopMediaNotification() {
        notificationManager.cancel(NOTIFICATION_ID)
        mediaSession?.isActive = false
    }

    fun dispose() {
        stopMediaNotification()
        if (receiverRegistered) {
            try {
                context.unregisterReceiver(mediaActionReceiver)
            } catch (_: Exception) {
            }
            receiverRegistered = false
        }
        mediaSession?.release()
        mediaSession = null
    }

    private fun actionPendingIntent(action: String, requestCode: Int): PendingIntent {
        val intent = Intent(action).setPackage(context.packageName)
        return PendingIntent.getBroadcast(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }
}
