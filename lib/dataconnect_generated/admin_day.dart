part of 'ember.dart';

class AdminDayVariablesBuilder {
  DateTime date;

  final FirebaseDataConnect _dataConnect;
  AdminDayVariablesBuilder(this._dataConnect, {required  this.date,});
  Deserializer<AdminDayData> dataDeserializer = (dynamic json)  => AdminDayData.fromJson(jsonDecode(json));
  Serializer<AdminDayVariables> varsSerializer = (AdminDayVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminDayData, AdminDayVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminDayData, AdminDayVariables> ref() {
    AdminDayVariables vars= AdminDayVariables(date: date,);
    return _dataConnect.query("AdminDay", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminDayBookings {
  final String id;
  final String code;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final int total;
  final int amountPaid;
  final String payOption;
  final String? payMethod;
  final String status;
  final Timestamp holdExpiresAt;
  final String source;
  final String? guestName;
  final String? guestPhone;
  final String? receiptUrl;
  final Timestamp? receiptCheckedAt;
  final bool lateNotice;
  final Timestamp? checkedInAt;
  final AdminDayBookingsCourt court;
  final AdminDayBookingsUser? user;
  AdminDayBookings.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  players = nativeFromJson<int>(json['players']),
  paddles = nativeFromJson<int>(json['paddles']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  payOption = nativeFromJson<String>(json['payOption']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  status = nativeFromJson<String>(json['status']),
  holdExpiresAt = Timestamp.fromJson(json['holdExpiresAt']),
  source = nativeFromJson<String>(json['source']),
  guestName = json['guestName'] == null ? null : nativeFromJson<String>(json['guestName']),
  guestPhone = json['guestPhone'] == null ? null : nativeFromJson<String>(json['guestPhone']),
  receiptUrl = json['receiptUrl'] == null ? null : nativeFromJson<String>(json['receiptUrl']),
  receiptCheckedAt = json['receiptCheckedAt'] == null ? null : Timestamp.fromJson(json['receiptCheckedAt']),
  lateNotice = nativeFromJson<bool>(json['lateNotice']),
  checkedInAt = json['checkedInAt'] == null ? null : Timestamp.fromJson(json['checkedInAt']),
  court = AdminDayBookingsCourt.fromJson(json['court']),
  user = json['user'] == null ? null : AdminDayBookingsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBookings otherTyped = other as AdminDayBookings;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    payOption == otherTyped.payOption && 
    payMethod == otherTyped.payMethod && 
    status == otherTyped.status && 
    holdExpiresAt == otherTyped.holdExpiresAt && 
    source == otherTyped.source && 
    guestName == otherTyped.guestName && 
    guestPhone == otherTyped.guestPhone && 
    receiptUrl == otherTyped.receiptUrl && 
    receiptCheckedAt == otherTyped.receiptCheckedAt && 
    lateNotice == otherTyped.lateNotice && 
    checkedInAt == otherTyped.checkedInAt && 
    court == otherTyped.court && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, startHour.hashCode, hours.hashCode, players.hashCode, paddles.hashCode, total.hashCode, amountPaid.hashCode, payOption.hashCode, payMethod.hashCode, status.hashCode, holdExpiresAt.hashCode, source.hashCode, guestName.hashCode, guestPhone.hashCode, receiptUrl.hashCode, receiptCheckedAt.hashCode, lateNotice.hashCode, checkedInAt.hashCode, court.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['players'] = nativeToJson<int>(players);
    json['paddles'] = nativeToJson<int>(paddles);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['payOption'] = nativeToJson<String>(payOption);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    json['status'] = nativeToJson<String>(status);
    json['holdExpiresAt'] = holdExpiresAt.toJson();
    json['source'] = nativeToJson<String>(source);
    if (guestName != null) {
      json['guestName'] = nativeToJson<String?>(guestName);
    }
    if (guestPhone != null) {
      json['guestPhone'] = nativeToJson<String?>(guestPhone);
    }
    if (receiptUrl != null) {
      json['receiptUrl'] = nativeToJson<String?>(receiptUrl);
    }
    if (receiptCheckedAt != null) {
      json['receiptCheckedAt'] = receiptCheckedAt!.toJson();
    }
    json['lateNotice'] = nativeToJson<bool>(lateNotice);
    if (checkedInAt != null) {
      json['checkedInAt'] = checkedInAt!.toJson();
    }
    json['court'] = court.toJson();
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  AdminDayBookings({
    required this.id,
    required this.code,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    required this.total,
    required this.amountPaid,
    required this.payOption,
    this.payMethod,
    required this.status,
    required this.holdExpiresAt,
    required this.source,
    this.guestName,
    this.guestPhone,
    this.receiptUrl,
    this.receiptCheckedAt,
    required this.lateNotice,
    this.checkedInAt,
    required this.court,
    this.user,
  });
}

@immutable
class AdminDayBookingsCourt {
  final String id;
  AdminDayBookingsCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBookingsCourt otherTyped = other as AdminDayBookingsCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDayBookingsCourt({
    required this.id,
  });
}

@immutable
class AdminDayBookingsUser {
  final String id;
  final String name;
  final String? phone;
  AdminDayBookingsUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  phone = json['phone'] == null ? null : nativeFromJson<String>(json['phone']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBookingsUser otherTyped = other as AdminDayBookingsUser;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    phone == otherTyped.phone;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, phone.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (phone != null) {
      json['phone'] = nativeToJson<String?>(phone);
    }
    return json;
  }

  AdminDayBookingsUser({
    required this.id,
    required this.name,
    this.phone,
  });
}

@immutable
class AdminDayBlockedHours {
  final String id;
  final int hour;
  final String reason;
  final AdminDayBlockedHoursCourt court;
  final AdminDayBlockedHoursOpenPlay? openPlay;
  AdminDayBlockedHours.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  hour = nativeFromJson<int>(json['hour']),
  reason = nativeFromJson<String>(json['reason']),
  court = AdminDayBlockedHoursCourt.fromJson(json['court']),
  openPlay = json['openPlay'] == null ? null : AdminDayBlockedHoursOpenPlay.fromJson(json['openPlay']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBlockedHours otherTyped = other as AdminDayBlockedHours;
    return id == otherTyped.id && 
    hour == otherTyped.hour && 
    reason == otherTyped.reason && 
    court == otherTyped.court && 
    openPlay == otherTyped.openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, hour.hashCode, reason.hashCode, court.hashCode, openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['hour'] = nativeToJson<int>(hour);
    json['reason'] = nativeToJson<String>(reason);
    json['court'] = court.toJson();
    if (openPlay != null) {
      json['openPlay'] = openPlay!.toJson();
    }
    return json;
  }

  AdminDayBlockedHours({
    required this.id,
    required this.hour,
    required this.reason,
    required this.court,
    this.openPlay,
  });
}

@immutable
class AdminDayBlockedHoursCourt {
  final String id;
  AdminDayBlockedHoursCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBlockedHoursCourt otherTyped = other as AdminDayBlockedHoursCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDayBlockedHoursCourt({
    required this.id,
  });
}

@immutable
class AdminDayBlockedHoursOpenPlay {
  final String id;
  AdminDayBlockedHoursOpenPlay.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayBlockedHoursOpenPlay otherTyped = other as AdminDayBlockedHoursOpenPlay;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDayBlockedHoursOpenPlay({
    required this.id,
  });
}

@immutable
class AdminDayQueueEntries {
  final String id;
  final String name;
  final String? phone;
  final int hours;
  final Timestamp arrivedAt;
  AdminDayQueueEntries.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  phone = json['phone'] == null ? null : nativeFromJson<String>(json['phone']),
  hours = nativeFromJson<int>(json['hours']),
  arrivedAt = Timestamp.fromJson(json['arrivedAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayQueueEntries otherTyped = other as AdminDayQueueEntries;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    phone == otherTyped.phone && 
    hours == otherTyped.hours && 
    arrivedAt == otherTyped.arrivedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, phone.hashCode, hours.hashCode, arrivedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (phone != null) {
      json['phone'] = nativeToJson<String?>(phone);
    }
    json['hours'] = nativeToJson<int>(hours);
    json['arrivedAt'] = arrivedAt.toJson();
    return json;
  }

  AdminDayQueueEntries({
    required this.id,
    required this.name,
    this.phone,
    required this.hours,
    required this.arrivedAt,
  });
}

@immutable
class AdminDayData {
  final List<AdminDayBookings> bookings;
  final List<AdminDayBlockedHours> blockedHours;
  final List<AdminDayQueueEntries> queueEntries;
  AdminDayData.fromJson(dynamic json):
  
  bookings = (json['bookings'] as List<dynamic>)
        .map((e) => AdminDayBookings.fromJson(e))
        .toList(),
  blockedHours = (json['blockedHours'] as List<dynamic>)
        .map((e) => AdminDayBlockedHours.fromJson(e))
        .toList(),
  queueEntries = (json['queueEntries'] as List<dynamic>)
        .map((e) => AdminDayQueueEntries.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayData otherTyped = other as AdminDayData;
    return bookings == otherTyped.bookings && 
    blockedHours == otherTyped.blockedHours && 
    queueEntries == otherTyped.queueEntries;
    
  }
  @override
  int get hashCode => Object.hashAll([bookings.hashCode, blockedHours.hashCode, queueEntries.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookings'] = bookings.map((e) => e.toJson()).toList();
    json['blockedHours'] = blockedHours.map((e) => e.toJson()).toList();
    json['queueEntries'] = queueEntries.map((e) => e.toJson()).toList();
    return json;
  }

  AdminDayData({
    required this.bookings,
    required this.blockedHours,
    required this.queueEntries,
  });
}

@immutable
class AdminDayVariables {
  final DateTime date;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminDayVariables.fromJson(Map<String, dynamic> json):
  
  date = nativeFromJson<DateTime>(json['date']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDayVariables otherTyped = other as AdminDayVariables;
    return date == otherTyped.date;
    
  }
  @override
  int get hashCode => date.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    return json;
  }

  AdminDayVariables({
    required this.date,
  });
}

