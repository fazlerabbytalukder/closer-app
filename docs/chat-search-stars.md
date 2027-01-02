# Private chat search and stars

Open Chat → search icon. All searches the loaded history; Starred shows private
bookmarks. Long-press an eligible message → Star privately, or use a result's
star button. Text, photo captions and voice messages have separate filters.
Voice has no transcription search, and photos have no OCR search.

Search text is matched on the device, with case and whitespace normalization.
No query history, search analytics event, third-party index, or additional
message/photo copy is created. Search starts with 100 recent messages. Search
older messages loads successive pages until another match or the end; Stop
ends further loading after the current request completes. Refresh starts a
new snapshot anchor to include new arrivals. Cached/offline results may be
incomplete; connect and refresh before relying on an empty result.

Each loaded page remains subscribed while the sheet is open. Firestore
cursors preserve timestamp nanoseconds and use document IDs to break ties.
The initial anchor excludes new arrivals until Refresh. Deletions may cause
page overlap; results are deduplicated by message ID.

Stars sync within the signed-in account at
`users/{uid}/chatStars/{pairId}/messages/{messageId}`. A record contains only
`starredAt`, a server timestamp. The partner cannot read or write these records.
This differs from the existing shared Save in chat action: a star never changes
TTL, shared-save state, or the original message. Only active pair members can
read stars. Rules permit owners to remove their pointers after unpairing.
Account deletion's existing recursive user-document deletion also removes stars.
Unavailable-source pointers can remain until removed/account deletion, but
cannot display source content that has disappeared.

Results and live message details hide deleted, expired, uploading, pending,
viewer-hidden, consumed unsaved after-viewing messages, events and snaps.
Reply previews are not searched. Detail views subscribe by ID and stop showing
content when deletion/expiry is observed. This follows the app's existing
Firestore cache and device-clock expiration behavior; it does not add remote
revocation while the device is offline. Queries and results are discarded on
account/pair change. Search input disables keyboard personalized learning.

## Release

Deploy `firestore.rules` before releasing the client; private stars require the
new nested owner-only rules. No new Cloud Function or composite Firestore
index is required. Existing notification-preview Cloud Functions deployment
is a separate outstanding release step.

## Verification

`test/chat_library_test.dart` covers visibility, text/caption matching, exact
cursors, pagination/live deletion/error, cancellation and timeout recovery.
UI tests exercise query entry, older-history loading, star/unstar, private
references, live deletion, account changes and keyboard/large-text layouts.
`test/filled_pages_test.dart` includes the library in the existing 15-language font-backed CI layout matrix. Firestore emulator
rules tests cover ownership, active pairs, unavailable sources, timestamp-only
records and cleanup. Rules test files run serially because they share one
emulator project and Firestore fixtures are cleared between tests. Tests use synthetic message content.
