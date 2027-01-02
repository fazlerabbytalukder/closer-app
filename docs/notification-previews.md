# Notification preview privacy

**Settings → Notifications → Notification previews**, or **Privacy → Notification
previews**, offers three choices for this phone:

- **Full content**: current behavior, including the sender, message and photo.
- **Name only**: an explicitly known sender and a translated generic message.
  Notifications without a sender (for example, calendar reminders) use Duosy.
  Secret admirers are never identified by this mode.
- **Generic message**: Duosy and a translated instruction to open the app.

The choice applies to the actual notification payload, including heads-up alerts
and previews while unlocked. It does not rely solely on Android's lock-screen
redaction setting. Android may hide more. Private modes remove notification
images, expanded message history and optional actions, suppress chat heads, and
retain the route for opening Duosy through its existing app-lock gate.
In-app notification banners use the same policy.

Home-screen widget content, an opened conversation and full-screen calendar alarm
screens are separate surfaces; this setting does not hide them. Calendar **notification**
titles and bodies are filtered at display time, so reminders scheduled earlier
respect a later preference. A currently ringing alarm is left running. Changing
the setting clears ordinary posted notifications, cached notification chat lines
and chat-head shortcuts. Already dispatched OS-rendered pushes cannot be recalled
from FCM and can still arrive with their earlier preview.

## Saving and receiving

The Firebase backend saves the policy through `registerFcmToken`, without asking
for notification permission. Success requires an explicit acknowledgement from
the server; a local queued write or an old backend returning only `{ok: true}`
is not treated as a saved policy. Internet access is required to change the
production preference. The local demo and Firebase-emulator app use a local setting.

`devices/{uid}.notificationPreviews` contains bounded `{token, mode}` entries for
the registered tokens, not message content. Token refresh includes this phone's
saved preference. Legacy clients that omit the field cannot reset an existing
choice. Explicit token removal or registration-time eviction drops its setting; moving it to another account
also removes its old-account metadata. Other phones keep their own settings.

`sendMulticast` groups tokens by policy, translates and sanitizes the visible
Android/FCM/iOS payloads separately, and preserves control routes and business
data used for widgets. Raw widget photo/caption data is intentionally preserved;
the new client's local notification renderer uses the privacy flag before
displaying it. The stricter of the local choice and a received flag wins, so an
older in-flight data push cannot weaken a newly saved local choice. Unknown
stored policy values fail closed to generic; a missing value retains the
previous full-preview behavior.

Native calendar notifications and bubbles read `FlutterSharedPreferences` keys
`flutter.notification_preview_v1` and `flutter.notification_preview_text_v1`.
Keep this contract aligned with `NotificationPreviews` if preference storage is
migrated. The generic text is refreshed when the app language changes.

## Release order

1. Deploy **all Cloud Functions** built from this revision, including
   `registerFcmToken` and every notification-producing function. The shared
   `sendMulticast` code is bundled into each function, so deploying only token
   registration is insufficient.
2. Distribute the updated app. Earlier app versions have no preview control.
3. On a real phone, verify each mode with the app open and closed, notification
   photos and grouped chat messages, native reminder notifications and chat heads.
   Confirm routing still passes through app lock. Verify two phones can choose
   different modes. Account for Android's own stricter notification settings.

Tests run headlessly; they do not send production pushes or deploy functions.
Automated checks cover payload redaction, all translations, per-token server
persistence, serialized Android notification payloads, stale pushes, saving,
failure/retry behavior, UI layouts and Android compilation. Physical lock-screen
and launcher behavior depends on Android/OEM settings and is not claimed as a
device-tested result.
