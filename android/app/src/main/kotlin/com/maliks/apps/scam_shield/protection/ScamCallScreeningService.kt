package com.maliks.apps.scam_shield.protection

import android.telecom.Call
import android.telecom.CallScreeningService
import android.util.Log

class ScamCallScreeningService : CallScreeningService() {
    override fun onScreenCall(callDetails: Call.Details) {
        val handle = callDetails.handle?.schemeSpecificPart.orEmpty()
        Log.i("ScamShieldCall", "Screening incoming call metadata for $handle")

        // Phase 6 scaffold: current behavior allows the call. A production
        // implementation should compare against synced scam-number reputation
        // data, then respond with silence/block/allow per user preference.
        respondToCall(
            callDetails,
            CallResponse.Builder()
                .setDisallowCall(false)
                .setRejectCall(false)
                .setSilenceCall(false)
                .setSkipCallLog(false)
                .setSkipNotification(false)
                .build(),
        )
    }
}
