# Usage and performance measurement

Measurement is off by default. People can enable **Usage & performance** from
the pairing screen's optional sheet or from **Me → Privacy**, and turn it off
in Privacy. Pairing and all other features work with measurement off.

## Events

| Event | Recorded when | Parameters |
| --- | --- | --- |
| `pairing_started` | An opted-in installation opens the pairing flow | None |
| `pairing_completed` | A pair is observed after a measured pairing start | None |
| `widget_installed` | The launcher reports at least one installed Duosy widget | None |
| `first_photo_ready` | A photo sent after opt-in has local bytes and saved widget data on the receiving phone | None |
| `app_startup` | An opted-in foreground startup attempt succeeds, fails or times out | `outcome`, `duration_bucket` |
| `widget_update` | Foreground widget data writes and redraw requests finish | `outcome`, `duration_bucket` |

Milestones are deduplicated locally per installation/consent period. Retries,
rebuilds and widget-pin requests do not count as successful installation.
Widget discovery includes widgets already installed when measurement is enabled.
Photo handling in a background isolate stores a pending observation; only the
foreground isolate emits it, including on the next launch. Pre-consent photos
and pending observations at a consent change are excluded. Sender timestamps
are compared with the receiving phone's opt-in time, so clock skew can omit a photo.
There is no photo/item ID in Analytics, and no end-to-end delivery acknowledgement
to the sender. `first_photo_ready` cannot prove the launcher rendered a photo or
that anyone saw it. Offline/device termination can lose events; SDK acceptance
and a local marker are not an exactly-once server transaction.

Durations are bucketed into `under_1s`, `1_to_3s`, `3_to_10s`, `10_to_30s`,
`30s_plus`. Startup starts with each initial/retry attempt and ends before
Analytics setup. It excludes later auth routing, the minimum splash delay and
first usable-frame rendering. Startup failures before Firebase can initialize
may be unobservable. Widget updates include image staging and redraw requests; a failed image or redraw request is `partial`. An exception is `error`.
Unchanged cached widget snapshots are not new samples. No network tracing SDK,
URL capture, frame-rate tracing or raw error text is used for these measurements.

## Viewing results

1. Open the existing Firebase project **duosy-f5bc2 → Project settings → Integrations**
   and verify Google Analytics is linked to a GA4 property. Link it if it is not.
   This repository does not provision or change the remote Analytics property.
   A read-only check on 2 January 2027 confirmed that this project already has
   an Analytics property linked; custom-dimension registration remains a console task.
2. In the linked GA4 property, register event-scoped custom dimensions
   `outcome` and `duration_bucket` for the timing reports. Leave advertising
   integrations and data sharing disabled unless separately reviewed.
3. In **Explore → Funnel exploration**, use `pairing_started → pairing_completed`
   for pairing completion. Use unique users and a consistent cohort/date window,
   not raw event counts. Inspect `pairing_completed → first_photo_ready` separately.
   Widget installation is a separate adoption report: photos can arrive before
   someone installs a widget, so a strict four-step funnel would hide valid usage.
4. Report unique users for `widget_installed`, and break down `app_startup` and
   `widget_update` by outcome and duration bucket. Compare app versions using the
   SDK's app-version dimension. Buckets support distributions, not exact p95s.

These reports represent consenting app installations, not all registered people
or pairs. Reinstallation, clearing app data, opting out/resetting Analytics, or
using multiple devices changes that population. Do not describe these counts as
all-user conversion or exact delivery rates. Automatic Analytics session/engagement
events may also appear for opted-in users. No Firebase Authentication user ID or
custom user properties are set by this integration.

## Build and release checks

Custom events are enabled only in release builds with the real Firebase backend;
local-backend, debug, profile and Firebase-emulator instrumentation is disabled.
Android debug/profile manifests also deactivate the native Analytics SDK. Native
defaults disable collection, automatic screen reporting and advertising identifiers;
advertising consent remains denied even when analytics consent is granted.

Before distributing the first build with this feature, publish the updated
`web/privacy.html`, update the Play Data safety answers described in
`docs/play-store-listing.md`, and verify the remote Analytics linkage/dimensions.
No policy, console setting, deployment or store submission is performed by tests.

Tests use an injected transport and never send measurement data. On an opted-in
release build on a real Android phone, validate receipt in Firebase/GA4 reports;
there is no debug override that sends development data to production. Verify that
opting out prevents further custom events and resets local Analytics data. A local
reset does not delete previously uploaded reports; use Google's data controls if
remote deletion or a different retention period is required.

Implementation: `lib/core/services/usage_metrics.dart`. Keep its typed, content-free
API: never add message text, names, account/pair/item identifiers, invite codes,
file paths, URLs, exception strings or arbitrary screen names as parameters.

SDK configuration and disclosure references: [collection controls](https://firebase.google.com/docs/analytics/android/configure-data-collection), [app consent mode](https://developers.google.com/tag-platform/security/guides/app-consent), [Play data disclosure](https://firebase.google.com/docs/android/play-data-disclosure).
