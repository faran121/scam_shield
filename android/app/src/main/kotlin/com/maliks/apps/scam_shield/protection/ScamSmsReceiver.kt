package com.maliks.apps.scam_shield.protection

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Telephony
import android.util.Log

class ScamSmsReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Telephony.Sms.Intents.SMS_RECEIVED_ACTION) return

        val messages = Telephony.Sms.Intents.getMessagesFromIntent(intent)
        val body = messages.joinToString(separator = "\n") { it.messageBody.orEmpty() }
        val sender = messages.firstOrNull()?.originatingAddress.orEmpty()

        // Phase 6 scaffold: route this to the shared detection engine through
        // authenticated backend calls after the explicit permission flow is live.
        Log.i("ScamShieldSms", "Received SMS from $sender with ${body.length} chars")
    }
}
