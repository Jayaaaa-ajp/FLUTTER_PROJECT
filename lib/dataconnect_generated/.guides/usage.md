# Basic Usage

```dart
EmberConnector.instance.AdminDay(adminDayVariables).execute();
EmberConnector.instance.AdminBookings(adminBookingsVariables).execute();
EmberConnector.instance.AdminBooking(adminBookingVariables).execute();
EmberConnector.instance.AdminRefunds().execute();
EmberConnector.instance.AdminReports().execute();
EmberConnector.instance.AdminPlayers().execute();
EmberConnector.instance.AdminClosedHours(adminClosedHoursVariables).execute();
EmberConnector.instance.AdminOpenPlays(adminOpenPlaysVariables).execute();
EmberConnector.instance.AdminAnnouncements().execute();
EmberConnector.instance.AdminSummary(adminSummaryVariables).execute();

```

## Optional Fields

Some operations may have optional fields. In these cases, the Flutter SDK exposes a builder method, and will have to be set separately.

Optional fields can be discovered based on classes that have `Optional` object types.

This is an example of a mutation with an optional field:

```dart
await EmberConnector.instance.SendFeedback({ ... })
.tags(...)
.execute();
```

Note: the above example is a mutation, but the same logic applies to query operations as well. Additionally, `createMovie` is an example, and may not be available to the user.

