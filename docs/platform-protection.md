# Platform Protection Notes

Phase 6 adds honest scaffolds for OS-native protection:

- Android: `ScamSmsReceiver` and `ScamCallScreeningService` are declared disabled by default. They must only be enabled after clear runtime permission and user setup flows.
- iOS: SMS Filter and Call Directory extension source folders are present, but the Xcode targets, entitlements, App Group, and provisioning must be wired before release.
- iOS SMS filtering can classify unknown senders only. It cannot read known-contact messages.
- iOS Call Directory uses a synced number list. It cannot analyze a live call.
- Android automatic SMS/call protection must route through the same detection core and backend boundary as manual checks.
