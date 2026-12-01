part of 'ember.dart';

class AdminBookingsVariablesBuilder {
  DateTime from;

  final FirebaseDataConnect _dataConnect;
  AdminBookingsVariablesBuilder(this._dataConnect, {required  this.from,});
  Deserializer<AdminBookingsData> dataDeserializer = (dynamic json)  => AdminBookingsData.fromJson(jsonDecode(json));
  Serializer<AdminBookingsVariables> varsSerializer = (AdminBookingsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminBookingsData, AdminBookingsVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminBookingsData, AdminBookingsVariables> ref() {
    AdminBookingsVariables vars= AdminBookingsVariables(from: from,);
    return _dataConnect.query("AdminBookings", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminBookingsActive {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final int amountPaid;
  final String status;
  final String source;
  final String? guestName;
  final String? receiptUrl;
  final Timestamp? receiptCheckedAt;
  final AdminBookingsActiveCourt court;
  final AdminBookingsActiveUser? user;
  AdminBookingsActive.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  status = nativeFromJson<String>(json['status']),
  source = nativeFromJson<String>(json['source']),
  guestName = json['guestName'] == null ? null : nativeFromJson<String>(json['guestName']),
  receiptUrl = json['receiptUrl'] == null ? null : nativeFromJson<String>(json['receiptUrl']),
  receiptCheckedAt = json['receiptCheckedAt'] == null ? null : Timestamp.fromJson(json['receiptCheckedAt']),
  court = AdminBookingsActiveCourt.fromJson(json['court']),
  user = json['user'] == null ? null : AdminBookingsActiveUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsActive otherTyped = other as AdminBookingsActive;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    status == otherTyped.status && 
    source == otherTyped.source && 
    guestName == otherTyped.guestName && 
    receiptUrl == otherTyped.receiptUrl && 
    receiptCheckedAt == otherTyped.receiptCheckedAt && 
    court == otherTyped.court && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, total.hashCode, amountPaid.hashCode, status.hashCode, source.hashCode, guestName.hashCode, receiptUrl.hashCode, receiptCheckedAt.hashCode, court.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['status'] = nativeToJson<String>(status);
    json['source'] = nativeToJson<String>(source);
    if (guestName != null) {
      json['guestName'] = nativeToJson<String?>(guestName);
    }
    if (receiptUrl != null) {
      json['receiptUrl'] = nativeToJson<String?>(receiptUrl);
    }
    if (receiptCheckedAt != null) {
      json['receiptCheckedAt'] = receiptCheckedAt!.toJson();
    }
    json['court'] = court.toJson();
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  AdminBookingsActive({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.total,
    required this.amountPaid,
    required this.status,
    required this.source,
    this.guestName,
    this.receiptUrl,
    this.receiptCheckedAt,
    required this.court,
    this.user,
  });
}

@immutable
class AdminBookingsActiveCourt {
  final String id;
  final String name;
  AdminBookingsActiveCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsActiveCourt otherTyped = other as AdminBookingsActiveCourt;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminBookingsActiveCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminBookingsActiveUser {
  final String id;
  final String name;
  AdminBookingsActiveUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsActiveUser otherTyped = other as AdminBookingsActiveUser;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminBookingsActiveUser({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminBookingsCancelled {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final int amountPaid;
  final String status;
  final String source;
  final String? guestName;
  final String? receiptUrl;
  final Timestamp? receiptCheckedAt;
  final AdminBookingsCancelledCourt court;
  final AdminBookingsCancelledUser? user;
  AdminBookingsCancelled.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  status = nativeFromJson<String>(json['status']),
  source = nativeFromJson<String>(json['source']),
  guestName = json['guestName'] == null ? null : nativeFromJson<String>(json['guestName']),
  receiptUrl = json['receiptUrl'] == null ? null : nativeFromJson<String>(json['receiptUrl']),
  receiptCheckedAt = json['receiptCheckedAt'] == null ? null : Timestamp.fromJson(json['receiptCheckedAt']),
  court = AdminBookingsCancelledCourt.fromJson(json['court']),
  user = json['user'] == null ? null : AdminBookingsCancelledUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsCancelled otherTyped = other as AdminBookingsCancelled;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    status == otherTyped.status && 
    source == otherTyped.source && 
    guestName == otherTyped.guestName && 
    receiptUrl == otherTyped.receiptUrl && 
    receiptCheckedAt == otherTyped.receiptCheckedAt && 
    court == otherTyped.court && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, total.hashCode, amountPaid.hashCode, status.hashCode, source.hashCode, guestName.hashCode, receiptUrl.hashCode, receiptCheckedAt.hashCode, court.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['status'] = nativeToJson<String>(status);
    json['source'] = nativeToJson<String>(source);
    if (guestName != null) {
      json['guestName'] = nativeToJson<String?>(guestName);
    }
    if (receiptUrl != null) {
      json['receiptUrl'] = nativeToJson<String?>(receiptUrl);
    }
    if (receiptCheckedAt != null) {
      json['receiptCheckedAt'] = receiptCheckedAt!.toJson();
    }
    json['court'] = court.toJson();
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  AdminBookingsCancelled({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.total,
    required this.amountPaid,
    required this.status,
    required this.source,
    this.guestName,
    this.receiptUrl,
    this.receiptCheckedAt,
    required this.court,
    this.user,
  });
}

@immutable
class AdminBookingsCancelledCourt {
  final String id;
  final String name;
  AdminBookingsCancelledCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsCancelledCourt otherTyped = other as AdminBookingsCancelledCourt;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminBookingsCancelledCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminBookingsCancelledUser {
  final String id;
  final String name;
  AdminBookingsCancelledUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsCancelledUser otherTyped = other as AdminBookingsCancelledUser;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminBookingsCancelledUser({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminBookingsData {
  final List<AdminBookingsActive> active;
  final List<AdminBookingsCancelled> cancelled;
  AdminBookingsData.fromJson(dynamic json):
  
  active = (json['active'] as List<dynamic>)
        .map((e) => AdminBookingsActive.fromJson(e))
        .toList(),
  cancelled = (json['cancelled'] as List<dynamic>)
        .map((e) => AdminBookingsCancelled.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsData otherTyped = other as AdminBookingsData;
    return active == otherTyped.active && 
    cancelled == otherTyped.cancelled;
    
  }
  @override
  int get hashCode => Object.hashAll([active.hashCode, cancelled.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['active'] = active.map((e) => e.toJson()).toList();
    json['cancelled'] = cancelled.map((e) => e.toJson()).toList();
    return json;
  }

  AdminBookingsData({
    required this.active,
    required this.cancelled,
  });
}

@immutable
class AdminBookingsVariables {
  final DateTime from;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminBookingsVariables.fromJson(Map<String, dynamic> json):
  
  from = nativeFromJson<DateTime>(json['from']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingsVariables otherTyped = other as AdminBookingsVariables;
    return from == otherTyped.from;
    
  }
  @override
  int get hashCode => from.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['from'] = nativeToJson<DateTime>(from);
    return json;
  }

  AdminBookingsVariables({
    required this.from,
  });
}

