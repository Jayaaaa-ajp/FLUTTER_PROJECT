# ember_connector SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
EmberConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### AdminDay
#### Required Arguments
```dart
DateTime date = ...;
EmberConnector.instance.adminDay(
  date: date,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminDayData, AdminDayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminDay(
  date: date,
);
AdminDayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime date = ...;

final ref = EmberConnector.instance.adminDay(
  date: date,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminBookings
#### Required Arguments
```dart
DateTime from = ...;
EmberConnector.instance.adminBookings(
  from: from,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminBookingsData, AdminBookingsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminBookings(
  from: from,
);
AdminBookingsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime from = ...;

final ref = EmberConnector.instance.adminBookings(
  from: from,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminBooking
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminBooking(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminBookingData, AdminBookingVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminBooking(
  id: id,
);
AdminBookingData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminBooking(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminRefunds
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.adminRefunds().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminRefundsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminRefunds();
AdminRefundsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.adminRefunds().ref();
ref.execute();

ref.subscribe(...);
```


### AdminReports
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.adminReports().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminReportsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminReports();
AdminReportsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.adminReports().ref();
ref.execute();

ref.subscribe(...);
```


### AdminPlayers
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.adminPlayers().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminPlayersData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminPlayers();
AdminPlayersData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.adminPlayers().ref();
ref.execute();

ref.subscribe(...);
```


### AdminClosedHours
#### Required Arguments
```dart
DateTime from = ...;
EmberConnector.instance.adminClosedHours(
  from: from,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminClosedHoursData, AdminClosedHoursVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminClosedHours(
  from: from,
);
AdminClosedHoursData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime from = ...;

final ref = EmberConnector.instance.adminClosedHours(
  from: from,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminOpenPlays
#### Required Arguments
```dart
DateTime from = ...;
EmberConnector.instance.adminOpenPlays(
  from: from,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminOpenPlaysData, AdminOpenPlaysVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminOpenPlays(
  from: from,
);
AdminOpenPlaysData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime from = ...;

final ref = EmberConnector.instance.adminOpenPlays(
  from: from,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminAnnouncements
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.adminAnnouncements().execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminAnnouncementsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminAnnouncements();
AdminAnnouncementsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.adminAnnouncements().ref();
ref.execute();

ref.subscribe(...);
```


### AdminSummary
#### Required Arguments
```dart
DateTime from = ...;
DateTime to = ...;
EmberConnector.instance.adminSummary(
  from: from,
  to: to,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminSummaryData, AdminSummaryVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminSummary(
  from: from,
  to: to,
);
AdminSummaryData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime from = ...;
DateTime to = ...;

final ref = EmberConnector.instance.adminSummary(
  from: from,
  to: to,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminReceipt
#### Required Arguments
```dart
String bookingId = ...;
EmberConnector.instance.adminReceipt(
  bookingId: bookingId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminReceiptData, AdminReceiptVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminReceipt(
  bookingId: bookingId,
);
AdminReceiptData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String bookingId = ...;

final ref = EmberConnector.instance.adminReceipt(
  bookingId: bookingId,
).ref();
ref.execute();

ref.subscribe(...);
```


### AdminReportPhoto
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminReportPhoto(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<AdminReportPhotoData, AdminReportPhotoVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.adminReportPhoto(
  id: id,
);
AdminReportPhotoData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminReportPhoto(
  id: id,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetSettings
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.getSettings().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetSettingsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.getSettings();
GetSettingsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.getSettings().ref();
ref.execute();

ref.subscribe(...);
```


### PublicOpenPlays
#### Required Arguments
```dart
DateTime from = ...;
EmberConnector.instance.publicOpenPlays(
  from: from,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<PublicOpenPlaysData, PublicOpenPlaysVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.publicOpenPlays(
  from: from,
);
PublicOpenPlaysData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime from = ...;

final ref = EmberConnector.instance.publicOpenPlays(
  from: from,
).ref();
ref.execute();

ref.subscribe(...);
```


### PublicQueue
#### Required Arguments
```dart
DateTime date = ...;
EmberConnector.instance.publicQueue(
  date: date,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<PublicQueueData, PublicQueueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.publicQueue(
  date: date,
);
PublicQueueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime date = ...;

final ref = EmberConnector.instance.publicQueue(
  date: date,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListCourts
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.listCourts().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListCourtsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.listCourts();
ListCourtsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.listCourts().ref();
ref.execute();

ref.subscribe(...);
```


### DayAvailability
#### Required Arguments
```dart
DateTime date = ...;
EmberConnector.instance.dayAvailability(
  date: date,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<DayAvailabilityData, DayAvailabilityVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.dayAvailability(
  date: date,
);
DayAvailabilityData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
DateTime date = ...;

final ref = EmberConnector.instance.dayAvailability(
  date: date,
).ref();
ref.execute();

ref.subscribe(...);
```


### LatestAnnouncement
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.latestAnnouncement().execute();
```



#### Return Type
`execute()` returns a `QueryResult<LatestAnnouncementData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.latestAnnouncement();
LatestAnnouncementData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.latestAnnouncement().ref();
ref.execute();

ref.subscribe(...);
```


### GetMe
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.getMe().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMeData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.getMe();
GetMeData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.getMe().ref();
ref.execute();

ref.subscribe(...);
```


### MyBookings
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.myBookings().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyBookingsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.myBookings();
MyBookingsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.myBookings().ref();
ref.execute();

ref.subscribe(...);
```


### MyReports
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.myReports().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyReportsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.myReports();
MyReportsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.myReports().ref();
ref.execute();

ref.subscribe(...);
```


### MyOpenPlayJoins
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.myOpenPlayJoins().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyOpenPlayJoinsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.myOpenPlayJoins();
MyOpenPlayJoinsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.myOpenPlayJoins().ref();
ref.execute();

ref.subscribe(...);
```


### MyData
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.myData().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyDataData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.myData();
MyDataData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.myData().ref();
ref.execute();

ref.subscribe(...);
```


### MyNotifications
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.myNotifications().execute();
```



#### Return Type
`execute()` returns a `QueryResult<MyNotificationsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await EmberConnector.instance.myNotifications();
MyNotificationsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.myNotifications().ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### AdminCheckIn
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminCheckIn(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCheckInData, AdminCheckInVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCheckIn(
  id: id,
);
AdminCheckInData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminCheckIn(
  id: id,
).ref();
ref.execute();
```


### AdminUndoCheckIn
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminUndoCheckIn(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminUndoCheckInData, AdminUndoCheckInVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminUndoCheckIn(
  id: id,
);
AdminUndoCheckInData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminUndoCheckIn(
  id: id,
).ref();
ref.execute();
```


### AdminMarkFullyPaid
#### Required Arguments
```dart
String id = ...;
int total = ...;
EmberConnector.instance.adminMarkFullyPaid(
  id: id,
  total: total,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminMarkFullyPaidData, AdminMarkFullyPaidVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminMarkFullyPaid(
  id: id,
  total: total,
);
AdminMarkFullyPaidData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
int total = ...;

final ref = EmberConnector.instance.adminMarkFullyPaid(
  id: id,
  total: total,
).ref();
ref.execute();
```


### AdminMarkPending
#### Required Arguments
```dart
String id = ...;
int amountPaid = ...;
EmberConnector.instance.adminMarkPending(
  id: id,
  amountPaid: amountPaid,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminMarkPendingData, AdminMarkPendingVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminMarkPending(
  id: id,
  amountPaid: amountPaid,
);
AdminMarkPendingData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
int amountPaid = ...;

final ref = EmberConnector.instance.adminMarkPending(
  id: id,
  amountPaid: amountPaid,
).ref();
ref.execute();
```


### AdminApprovePayment
#### Required Arguments
```dart
String id = ...;
String userId = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminApprovePayment(
  id: id,
  userId: userId,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminApprovePaymentData, AdminApprovePaymentVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminApprovePayment(
  id: id,
  userId: userId,
  title: title,
  body: body,
);
AdminApprovePaymentData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminApprovePayment(
  id: id,
  userId: userId,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminRejectPayment
#### Required Arguments
```dart
String id = ...;
String userId = ...;
String reason = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminRejectPayment(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminRejectPaymentData, AdminRejectPaymentVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminRejectPayment(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
);
AdminRejectPaymentData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
String reason = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminRejectPayment(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminCancelUnpaid
#### Required Arguments
```dart
String id = ...;
String userId = ...;
String reason = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminCancelUnpaid(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCancelUnpaidData, AdminCancelUnpaidVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCancelUnpaid(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
);
AdminCancelUnpaidData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
String reason = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminCancelUnpaid(
  id: id,
  userId: userId,
  reason: reason,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminNoShow
#### Required Arguments
```dart
String id = ...;
String userId = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminNoShow(
  id: id,
  userId: userId,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminNoShowData, AdminNoShowVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminNoShow(
  id: id,
  userId: userId,
  title: title,
  body: body,
);
AdminNoShowData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminNoShow(
  id: id,
  userId: userId,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminCancelAndRefund
#### Required Arguments
```dart
String id = ...;
String userId = ...;
int amount = ...;
String reason = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminCancelAndRefund(
  id: id,
  userId: userId,
  amount: amount,
  reason: reason,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCancelAndRefundData, AdminCancelAndRefundVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCancelAndRefund(
  id: id,
  userId: userId,
  amount: amount,
  reason: reason,
  title: title,
  body: body,
);
AdminCancelAndRefundData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
int amount = ...;
String reason = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminCancelAndRefund(
  id: id,
  userId: userId,
  amount: amount,
  reason: reason,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminCancelWalkIn
#### Required Arguments
```dart
String id = ...;
String reason = ...;
EmberConnector.instance.adminCancelWalkIn(
  id: id,
  reason: reason,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCancelWalkInData, AdminCancelWalkInVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCancelWalkIn(
  id: id,
  reason: reason,
);
AdminCancelWalkInData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String reason = ...;

final ref = EmberConnector.instance.adminCancelWalkIn(
  id: id,
  reason: reason,
).ref();
ref.execute();
```


### AdminDecideRefund
#### Required Arguments
```dart
String id = ...;
String bookingId = ...;
String userId = ...;
String status = ...;
String bookingStatus = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminDecideRefund(
  id: id,
  bookingId: bookingId,
  userId: userId,
  status: status,
  bookingStatus: bookingStatus,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminDecideRefundData, AdminDecideRefundVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminDecideRefund(
  id: id,
  bookingId: bookingId,
  userId: userId,
  status: status,
  bookingStatus: bookingStatus,
  title: title,
  body: body,
);
AdminDecideRefundData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String bookingId = ...;
String userId = ...;
String status = ...;
String bookingStatus = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminDecideRefund(
  id: id,
  bookingId: bookingId,
  userId: userId,
  status: status,
  bookingStatus: bookingStatus,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminSetReportStatus
#### Required Arguments
```dart
String id = ...;
String userId = ...;
String status = ...;
String title = ...;
String body = ...;
EmberConnector.instance.adminSetReportStatus(
  id: id,
  userId: userId,
  status: status,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminSetReportStatusData, AdminSetReportStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminSetReportStatus(
  id: id,
  userId: userId,
  status: status,
  title: title,
  body: body,
);
AdminSetReportStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String userId = ...;
String status = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.adminSetReportStatus(
  id: id,
  userId: userId,
  status: status,
  title: title,
  body: body,
).ref();
ref.execute();
```


### AdminWalkIn1
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
String name = ...;
String payMethod = ...;
int total = ...;
EmberConnector.instance.adminWalkIn1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  name: name,
  payMethod: payMethod,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AdminWalkIn1, we created `AdminWalkIn1Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AdminWalkIn1VariablesBuilder {
  ...
   AdminWalkIn1VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.adminWalkIn1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  name: name,
  payMethod: payMethod,
  total: total,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AdminWalkIn1Data, AdminWalkIn1Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminWalkIn1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  name: name,
  payMethod: payMethod,
  total: total,
);
AdminWalkIn1Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
String name = ...;
String payMethod = ...;
int total = ...;

final ref = EmberConnector.instance.adminWalkIn1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  name: name,
  payMethod: payMethod,
  total: total,
).ref();
ref.execute();
```


### AdminWalkIn2
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
String name = ...;
String payMethod = ...;
int total = ...;
EmberConnector.instance.adminWalkIn2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  name: name,
  payMethod: payMethod,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AdminWalkIn2, we created `AdminWalkIn2Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AdminWalkIn2VariablesBuilder {
  ...
   AdminWalkIn2VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.adminWalkIn2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  name: name,
  payMethod: payMethod,
  total: total,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AdminWalkIn2Data, AdminWalkIn2Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminWalkIn2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  name: name,
  payMethod: payMethod,
  total: total,
);
AdminWalkIn2Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
String name = ...;
String payMethod = ...;
int total = ...;

final ref = EmberConnector.instance.adminWalkIn2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  name: name,
  payMethod: payMethod,
  total: total,
).ref();
ref.execute();
```


### AdminWalkIn3
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
String name = ...;
String payMethod = ...;
int total = ...;
EmberConnector.instance.adminWalkIn3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  name: name,
  payMethod: payMethod,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AdminWalkIn3, we created `AdminWalkIn3Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AdminWalkIn3VariablesBuilder {
  ...
   AdminWalkIn3VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.adminWalkIn3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  name: name,
  payMethod: payMethod,
  total: total,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AdminWalkIn3Data, AdminWalkIn3Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminWalkIn3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  name: name,
  payMethod: payMethod,
  total: total,
);
AdminWalkIn3Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
String name = ...;
String payMethod = ...;
int total = ...;

final ref = EmberConnector.instance.adminWalkIn3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  name: name,
  payMethod: payMethod,
  total: total,
).ref();
ref.execute();
```


### AdminQueueAdd
#### Required Arguments
```dart
String name = ...;
int hours = ...;
DateTime date = ...;
EmberConnector.instance.adminQueueAdd(
  name: name,
  hours: hours,
  date: date,
).execute();
```

#### Optional Arguments
We return a builder for each query. For AdminQueueAdd, we created `AdminQueueAddBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AdminQueueAddVariablesBuilder {
  ...
   AdminQueueAddVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.adminQueueAdd(
  name: name,
  hours: hours,
  date: date,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AdminQueueAddData, AdminQueueAddVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminQueueAdd(
  name: name,
  hours: hours,
  date: date,
);
AdminQueueAddData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
int hours = ...;
DateTime date = ...;

final ref = EmberConnector.instance.adminQueueAdd(
  name: name,
  hours: hours,
  date: date,
).ref();
ref.execute();
```


### AdminQueueSetStatus
#### Required Arguments
```dart
String id = ...;
String status = ...;
EmberConnector.instance.adminQueueSetStatus(
  id: id,
  status: status,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminQueueSetStatusData, AdminQueueSetStatusVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminQueueSetStatus(
  id: id,
  status: status,
);
AdminQueueSetStatusData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String status = ...;

final ref = EmberConnector.instance.adminQueueSetStatus(
  id: id,
  status: status,
).ref();
ref.execute();
```


### AdminBlockHours
#### Required Arguments
```dart
String courtId = ...;
DateTime date = ...;
int hours = ...;
String reason = ...;
EmberConnector.instance.adminBlockHours(
  courtId: courtId,
  date: date,
  hours: hours,
  reason: reason,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminBlockHoursData, AdminBlockHoursVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminBlockHours(
  courtId: courtId,
  date: date,
  hours: hours,
  reason: reason,
);
AdminBlockHoursData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String courtId = ...;
DateTime date = ...;
int hours = ...;
String reason = ...;

final ref = EmberConnector.instance.adminBlockHours(
  courtId: courtId,
  date: date,
  hours: hours,
  reason: reason,
).ref();
ref.execute();
```


### AdminUnblockHours
#### Required Arguments
```dart
String ids = ...;
EmberConnector.instance.adminUnblockHours(
  ids: ids,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminUnblockHoursData, AdminUnblockHoursVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminUnblockHours(
  ids: ids,
);
AdminUnblockHoursData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String ids = ...;

final ref = EmberConnector.instance.adminUnblockHours(
  ids: ids,
).ref();
ref.execute();
```


### AdminSavePrices
#### Required Arguments
```dart
int rateMorning = ...;
int rateMidday = ...;
int rateAfternoon = ...;
int rateEvening = ...;
EmberConnector.instance.adminSavePrices(
  rateMorning: rateMorning,
  rateMidday: rateMidday,
  rateAfternoon: rateAfternoon,
  rateEvening: rateEvening,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminSavePricesData, AdminSavePricesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminSavePrices(
  rateMorning: rateMorning,
  rateMidday: rateMidday,
  rateAfternoon: rateAfternoon,
  rateEvening: rateEvening,
);
AdminSavePricesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
int rateMorning = ...;
int rateMidday = ...;
int rateAfternoon = ...;
int rateEvening = ...;

final ref = EmberConnector.instance.adminSavePrices(
  rateMorning: rateMorning,
  rateMidday: rateMidday,
  rateAfternoon: rateAfternoon,
  rateEvening: rateEvening,
).ref();
ref.execute();
```


### AdminSetOpenPlayPrice
#### Required Arguments
```dart
int price = ...;
EmberConnector.instance.adminSetOpenPlayPrice(
  price: price,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminSetOpenPlayPriceData, AdminSetOpenPlayPriceVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminSetOpenPlayPrice(
  price: price,
);
AdminSetOpenPlayPriceData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
int price = ...;

final ref = EmberConnector.instance.adminSetOpenPlayPrice(
  price: price,
).ref();
ref.execute();
```


### AdminCreateOpenPlay
#### Required Arguments
```dart
String courtId = ...;
DateTime date = ...;
int startHour = ...;
int hours = ...;
int maxPlayers = ...;
String level = ...;
int price = ...;
EmberConnector.instance.adminCreateOpenPlay(
  courtId: courtId,
  date: date,
  startHour: startHour,
  hours: hours,
  maxPlayers: maxPlayers,
  level: level,
  price: price,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCreateOpenPlayData, AdminCreateOpenPlayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCreateOpenPlay(
  courtId: courtId,
  date: date,
  startHour: startHour,
  hours: hours,
  maxPlayers: maxPlayers,
  level: level,
  price: price,
);
AdminCreateOpenPlayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String courtId = ...;
DateTime date = ...;
int startHour = ...;
int hours = ...;
int maxPlayers = ...;
String level = ...;
int price = ...;

final ref = EmberConnector.instance.adminCreateOpenPlay(
  courtId: courtId,
  date: date,
  startHour: startHour,
  hours: hours,
  maxPlayers: maxPlayers,
  level: level,
  price: price,
).ref();
ref.execute();
```


### AdminCancelOpenPlay
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminCancelOpenPlay(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminCancelOpenPlayData, AdminCancelOpenPlayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminCancelOpenPlay(
  id: id,
);
AdminCancelOpenPlayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminCancelOpenPlay(
  id: id,
).ref();
ref.execute();
```


### AdminAnnounceAll
#### Required Arguments
```dart
String title = ...;
String message = ...;
EmberConnector.instance.adminAnnounceAll(
  title: title,
  message: message,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminAnnounceAllData, AdminAnnounceAllVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminAnnounceAll(
  title: title,
  message: message,
);
AdminAnnounceAllData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String title = ...;
String message = ...;

final ref = EmberConnector.instance.adminAnnounceAll(
  title: title,
  message: message,
).ref();
ref.execute();
```


### AdminAnnounceToday
#### Required Arguments
```dart
String title = ...;
String message = ...;
DateTime date = ...;
EmberConnector.instance.adminAnnounceToday(
  title: title,
  message: message,
  date: date,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminAnnounceTodayData, AdminAnnounceTodayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminAnnounceToday(
  title: title,
  message: message,
  date: date,
);
AdminAnnounceTodayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String title = ...;
String message = ...;
DateTime date = ...;

final ref = EmberConnector.instance.adminAnnounceToday(
  title: title,
  message: message,
  date: date,
).ref();
ref.execute();
```


### AdminRemoveAnnouncement
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.adminRemoveAnnouncement(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AdminRemoveAnnouncementData, AdminRemoveAnnouncementVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminRemoveAnnouncement(
  id: id,
);
AdminRemoveAnnouncementData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.adminRemoveAnnouncement(
  id: id,
).ref();
ref.execute();
```


### AdminSavePaymentAccounts
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.adminSavePaymentAccounts().execute();
```

#### Optional Arguments
We return a builder for each query. For AdminSavePaymentAccounts, we created `AdminSavePaymentAccountsBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class AdminSavePaymentAccountsVariablesBuilder {
  ...
 
  AdminSavePaymentAccountsVariablesBuilder accountName(String? t) {
   _accountName.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder gcashNumber(String? t) {
   _gcashNumber.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder mayaNumber(String? t) {
   _mayaNumber.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder bankName(String? t) {
   _bankName.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder bankAccount(String? t) {
   _bankAccount.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.adminSavePaymentAccounts()
.accountName(accountName)
.gcashNumber(gcashNumber)
.mayaNumber(mayaNumber)
.bankName(bankName)
.bankAccount(bankAccount)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<AdminSavePaymentAccountsData, AdminSavePaymentAccountsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.adminSavePaymentAccounts();
AdminSavePaymentAccountsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.adminSavePaymentAccounts().ref();
ref.execute();
```


### UpsertMe
#### Required Arguments
```dart
String name = ...;
String email = ...;
EmberConnector.instance.upsertMe(
  name: name,
  email: email,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpsertMe, we created `UpsertMeBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpsertMeVariablesBuilder {
  ...
   UpsertMeVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.upsertMe(
  name: name,
  email: email,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpsertMeData, UpsertMeVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.upsertMe(
  name: name,
  email: email,
);
UpsertMeData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
String email = ...;

final ref = EmberConnector.instance.upsertMe(
  name: name,
  email: email,
).ref();
ref.execute();
```


### AcceptPrivacy
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.acceptPrivacy().execute();
```



#### Return Type
`execute()` returns a `OperationResult<AcceptPrivacyData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.acceptPrivacy();
AcceptPrivacyData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.acceptPrivacy().ref();
ref.execute();
```


### UpdateProfile
#### Required Arguments
```dart
String name = ...;
EmberConnector.instance.updateProfile(
  name: name,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateProfile, we created `UpdateProfileBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateProfileVariablesBuilder {
  ...
   UpdateProfileVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.updateProfile(
  name: name,
)
.phone(phone)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateProfileData, UpdateProfileVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.updateProfile(
  name: name,
);
UpdateProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;

final ref = EmberConnector.instance.updateProfile(
  name: name,
).ref();
ref.execute();
```


### UpdateNotificationPrefs
#### Required Arguments
```dart
int reminderHours = ...;
bool gameReminders = ...;
bool courtUpdates = ...;
EmberConnector.instance.updateNotificationPrefs(
  reminderHours: reminderHours,
  gameReminders: gameReminders,
  courtUpdates: courtUpdates,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpdateNotificationPrefsData, UpdateNotificationPrefsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.updateNotificationPrefs(
  reminderHours: reminderHours,
  gameReminders: gameReminders,
  courtUpdates: courtUpdates,
);
UpdateNotificationPrefsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
int reminderHours = ...;
bool gameReminders = ...;
bool courtUpdates = ...;

final ref = EmberConnector.instance.updateNotificationPrefs(
  reminderHours: reminderHours,
  gameReminders: gameReminders,
  courtUpdates: courtUpdates,
).ref();
ref.execute();
```


### HoldBooking1
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;
EmberConnector.instance.holdBooking1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For HoldBooking1, we created `HoldBooking1Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class HoldBooking1VariablesBuilder {
  ...
   HoldBooking1VariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.holdBooking1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<HoldBooking1Data, HoldBooking1Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.holdBooking1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
);
HoldBooking1Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;

final ref = EmberConnector.instance.holdBooking1(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).ref();
ref.execute();
```


### HoldBooking2
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;
EmberConnector.instance.holdBooking2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For HoldBooking2, we created `HoldBooking2Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class HoldBooking2VariablesBuilder {
  ...
   HoldBooking2VariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.holdBooking2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<HoldBooking2Data, HoldBooking2Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.holdBooking2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
);
HoldBooking2Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;

final ref = EmberConnector.instance.holdBooking2(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).ref();
ref.execute();
```


### HoldBooking3
#### Required Arguments
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;
EmberConnector.instance.holdBooking3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For HoldBooking3, we created `HoldBooking3Builder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class HoldBooking3VariablesBuilder {
  ...
   HoldBooking3VariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.holdBooking3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<HoldBooking3Data, HoldBooking3Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.holdBooking3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
);
HoldBooking3Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String code = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
int players = ...;
int paddles = ...;
int courtTotal = ...;
int paddleTotal = ...;
int total = ...;

final ref = EmberConnector.instance.holdBooking3(
  code: code,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  players: players,
  paddles: paddles,
  courtTotal: courtTotal,
  paddleTotal: paddleTotal,
  total: total,
).ref();
ref.execute();
```


### UpdateHold
#### Required Arguments
```dart
String id = ...;
int players = ...;
int paddles = ...;
int paddleTotal = ...;
int total = ...;
EmberConnector.instance.updateHold(
  id: id,
  players: players,
  paddles: paddles,
  paddleTotal: paddleTotal,
  total: total,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateHold, we created `UpdateHoldBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateHoldVariablesBuilder {
  ...
   UpdateHoldVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.updateHold(
  id: id,
  players: players,
  paddles: paddles,
  paddleTotal: paddleTotal,
  total: total,
)
.note(note)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateHoldData, UpdateHoldVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.updateHold(
  id: id,
  players: players,
  paddles: paddles,
  paddleTotal: paddleTotal,
  total: total,
);
UpdateHoldData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
int players = ...;
int paddles = ...;
int paddleTotal = ...;
int total = ...;

final ref = EmberConnector.instance.updateHold(
  id: id,
  players: players,
  paddles: paddles,
  paddleTotal: paddleTotal,
  total: total,
).ref();
ref.execute();
```


### SubmitPayment
#### Required Arguments
```dart
String id = ...;
String payMethod = ...;
String payOption = ...;
int amountPaid = ...;
String image = ...;
String title = ...;
String body = ...;
EmberConnector.instance.submitPayment(
  id: id,
  payMethod: payMethod,
  payOption: payOption,
  amountPaid: amountPaid,
  image: image,
  title: title,
  body: body,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SubmitPaymentData, SubmitPaymentVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.submitPayment(
  id: id,
  payMethod: payMethod,
  payOption: payOption,
  amountPaid: amountPaid,
  image: image,
  title: title,
  body: body,
);
SubmitPaymentData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String payMethod = ...;
String payOption = ...;
int amountPaid = ...;
String image = ...;
String title = ...;
String body = ...;

final ref = EmberConnector.instance.submitPayment(
  id: id,
  payMethod: payMethod,
  payOption: payOption,
  amountPaid: amountPaid,
  image: image,
  title: title,
  body: body,
).ref();
ref.execute();
```


### RescheduleBooking1
#### Required Arguments
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int courtTotal = ...;
int total = ...;
EmberConnector.instance.rescheduleBooking1(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  courtTotal: courtTotal,
  total: total,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RescheduleBooking1Data, RescheduleBooking1Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.rescheduleBooking1(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  courtTotal: courtTotal,
  total: total,
);
RescheduleBooking1Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int courtTotal = ...;
int total = ...;

final ref = EmberConnector.instance.rescheduleBooking1(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  courtTotal: courtTotal,
  total: total,
).ref();
ref.execute();
```


### RescheduleBooking2
#### Required Arguments
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int courtTotal = ...;
int total = ...;
EmberConnector.instance.rescheduleBooking2(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  courtTotal: courtTotal,
  total: total,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RescheduleBooking2Data, RescheduleBooking2Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.rescheduleBooking2(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  courtTotal: courtTotal,
  total: total,
);
RescheduleBooking2Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int courtTotal = ...;
int total = ...;

final ref = EmberConnector.instance.rescheduleBooking2(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  courtTotal: courtTotal,
  total: total,
).ref();
ref.execute();
```


### RescheduleBooking3
#### Required Arguments
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
int courtTotal = ...;
int total = ...;
EmberConnector.instance.rescheduleBooking3(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  courtTotal: courtTotal,
  total: total,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RescheduleBooking3Data, RescheduleBooking3Variables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.rescheduleBooking3(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  courtTotal: courtTotal,
  total: total,
);
RescheduleBooking3Data data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String courtId = ...;
DateTime date = ...;
int h1 = ...;
int h2 = ...;
int h3 = ...;
int courtTotal = ...;
int total = ...;

final ref = EmberConnector.instance.rescheduleBooking3(
  id: id,
  courtId: courtId,
  date: date,
  h1: h1,
  h2: h2,
  h3: h3,
  courtTotal: courtTotal,
  total: total,
).ref();
ref.execute();
```


### RequestRescheduleRefund
#### Required Arguments
```dart
String bookingId = ...;
int amount = ...;
EmberConnector.instance.requestRescheduleRefund(
  bookingId: bookingId,
  amount: amount,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<RequestRescheduleRefundData, RequestRescheduleRefundVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.requestRescheduleRefund(
  bookingId: bookingId,
  amount: amount,
);
RequestRescheduleRefundData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String bookingId = ...;
int amount = ...;

final ref = EmberConnector.instance.requestRescheduleRefund(
  bookingId: bookingId,
  amount: amount,
).ref();
ref.execute();
```


### SetLateNotice
#### Required Arguments
```dart
String id = ...;
bool late = ...;
EmberConnector.instance.setLateNotice(
  id: id,
  late: late,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SetLateNoticeData, SetLateNoticeVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.setLateNotice(
  id: id,
  late: late,
);
SetLateNoticeData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
bool late = ...;

final ref = EmberConnector.instance.setLateNotice(
  id: id,
  late: late,
).ref();
ref.execute();
```


### SendReport
#### Required Arguments
```dart
String category = ...;
String message = ...;
EmberConnector.instance.sendReport(
  category: category,
  message: message,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SendReport, we created `SendReportBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SendReportVariablesBuilder {
  ...
   SendReportVariablesBuilder bookingId(String? t) {
   _bookingId.value = t;
   return this;
  }
  SendReportVariablesBuilder photo(String? t) {
   _photo.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.sendReport(
  category: category,
  message: message,
)
.bookingId(bookingId)
.photo(photo)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SendReportData, SendReportVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.sendReport(
  category: category,
  message: message,
);
SendReportData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String category = ...;
String message = ...;

final ref = EmberConnector.instance.sendReport(
  category: category,
  message: message,
).ref();
ref.execute();
```


### SendFeedback
#### Required Arguments
```dart
int rating = ...;
EmberConnector.instance.sendFeedback(
  rating: rating,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SendFeedback, we created `SendFeedbackBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SendFeedbackVariablesBuilder {
  ...
   SendFeedbackVariablesBuilder tags(List<String>? t) {
   _tags.value = t;
   return this;
  }
  SendFeedbackVariablesBuilder message(String? t) {
   _message.value = t;
   return this;
  }

  ...
}
EmberConnector.instance.sendFeedback(
  rating: rating,
)
.tags(tags)
.message(message)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<SendFeedbackData, SendFeedbackVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.sendFeedback(
  rating: rating,
);
SendFeedbackData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
int rating = ...;

final ref = EmberConnector.instance.sendFeedback(
  rating: rating,
).ref();
ref.execute();
```


### JoinOpenPlay
#### Required Arguments
```dart
String openPlayId = ...;
int heads = ...;
int amount = ...;
String payMethod = ...;
String image = ...;
EmberConnector.instance.joinOpenPlay(
  openPlayId: openPlayId,
  heads: heads,
  amount: amount,
  payMethod: payMethod,
  image: image,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<JoinOpenPlayData, JoinOpenPlayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.joinOpenPlay(
  openPlayId: openPlayId,
  heads: heads,
  amount: amount,
  payMethod: payMethod,
  image: image,
);
JoinOpenPlayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String openPlayId = ...;
int heads = ...;
int amount = ...;
String payMethod = ...;
String image = ...;

final ref = EmberConnector.instance.joinOpenPlay(
  openPlayId: openPlayId,
  heads: heads,
  amount: amount,
  payMethod: payMethod,
  image: image,
).ref();
ref.execute();
```


### DeleteMyAccount
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.deleteMyAccount().execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteMyAccountData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.deleteMyAccount();
DeleteMyAccountData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.deleteMyAccount().ref();
ref.execute();
```


### ReleaseHold
#### Required Arguments
```dart
String id = ...;
EmberConnector.instance.releaseHold(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<ReleaseHoldData, ReleaseHoldVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.releaseHold(
  id: id,
);
ReleaseHoldData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = EmberConnector.instance.releaseHold(
  id: id,
).ref();
ref.execute();
```


### CancelBooking
#### Required Arguments
```dart
String id = ...;
String reason = ...;
int refundAmount = ...;
String refundStatus = ...;
EmberConnector.instance.cancelBooking(
  id: id,
  reason: reason,
  refundAmount: refundAmount,
  refundStatus: refundStatus,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CancelBookingData, CancelBookingVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.cancelBooking(
  id: id,
  reason: reason,
  refundAmount: refundAmount,
  refundStatus: refundStatus,
);
CancelBookingData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;
String reason = ...;
int refundAmount = ...;
String refundStatus = ...;

final ref = EmberConnector.instance.cancelBooking(
  id: id,
  reason: reason,
  refundAmount: refundAmount,
  refundStatus: refundStatus,
).ref();
ref.execute();
```


### MarkAllNotificationsRead
#### Required Arguments
```dart
// No required arguments
EmberConnector.instance.markAllNotificationsRead().execute();
```



#### Return Type
`execute()` returns a `OperationResult<MarkAllNotificationsReadData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await EmberConnector.instance.markAllNotificationsRead();
MarkAllNotificationsReadData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = EmberConnector.instance.markAllNotificationsRead().ref();
ref.execute();
```

