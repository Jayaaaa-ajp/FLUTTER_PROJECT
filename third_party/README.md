# third_party

## firebase_data_connect (0.4.1, patched)

A copy of the official `firebase_data_connect` 0.4.1 package with one change in
`lib/src/optional.dart` → `nativeFromJson`, marked `EMBER PATCH`.

**Why:** on the real (production) Data Connect service, mutations that return
an affected-row count (`bookingHour_deleteMany`, `booking_updateMany`,
`_execute`, …) came back in a shape the stock decoder rejects with
`UnimplementedError: This type is unimplemented: int`. The booking was saved,
but the app showed an error. The patch reads numbers leniently (null → 0,
numeric text, or a single wrapped number). The app never uses these counts.

It is wired in through `dependency_overrides` in `pubspec.yaml`. When upgrading
`firebase_data_connect`, check whether the official version decodes these
counts correctly; if it does, delete this folder and the override.
