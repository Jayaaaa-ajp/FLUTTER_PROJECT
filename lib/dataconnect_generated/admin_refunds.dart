part of 'ember.dart';

class AdminRefundsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AdminRefundsVariablesBuilder(this._dataConnect, );
  Deserializer<AdminRefundsData> dataDeserializer = (dynamic json)  => AdminRefundsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<AdminRefundsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<AdminRefundsData, void> ref() {
    
    return _dataConnect.query("AdminRefunds", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AdminRefundsRefunds {
  final String id;
  final int amount;
  final String reason;
  final String status;
  final Timestamp createdAt;
  final Timestamp? decidedAt;
  final AdminRefundsRefundsUser user;
  final AdminRefundsRefundsBooking? booking;
  final AdminRefundsRefundsOpenPlayJoin? openPlayJoin;
  AdminRefundsRefunds.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  amount = nativeFromJson<int>(json['amount']),
  reason = nativeFromJson<String>(json['reason']),
  status = nativeFromJson<String>(json['status']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  decidedAt = json['decidedAt'] == null ? null : Timestamp.fromJson(json['decidedAt']),
  user = AdminRefundsRefundsUser.fromJson(json['user']),
  booking = json['booking'] == null ? null : AdminRefundsRefundsBooking.fromJson(json['booking']),
  openPlayJoin = json['openPlayJoin'] == null ? null : AdminRefundsRefundsOpenPlayJoin.fromJson(json['openPlayJoin']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefunds otherTyped = other as AdminRefundsRefunds;
    return id == otherTyped.id && 
    amount == otherTyped.amount && 
    reason == otherTyped.reason && 
    status == otherTyped.status && 
    createdAt == otherTyped.createdAt && 
    decidedAt == otherTyped.decidedAt && 
    user == otherTyped.user && 
    booking == otherTyped.booking && 
    openPlayJoin == otherTyped.openPlayJoin;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, amount.hashCode, reason.hashCode, status.hashCode, createdAt.hashCode, decidedAt.hashCode, user.hashCode, booking.hashCode, openPlayJoin.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['amount'] = nativeToJson<int>(amount);
    json['reason'] = nativeToJson<String>(reason);
    json['status'] = nativeToJson<String>(status);
    json['createdAt'] = createdAt.toJson();
    if (decidedAt != null) {
      json['decidedAt'] = decidedAt!.toJson();
    }
    json['user'] = user.toJson();
    if (booking != null) {
      json['booking'] = booking!.toJson();
    }
    if (openPlayJoin != null) {
      json['openPlayJoin'] = openPlayJoin!.toJson();
    }
    return json;
  }

  AdminRefundsRefunds({
    required this.id,
    required this.amount,
    required this.reason,
    required this.status,
    required this.createdAt,
    this.decidedAt,
    required this.user,
    this.booking,
    this.openPlayJoin,
  });
}

@immutable
class AdminRefundsRefundsUser {
  final String id;
  final String name;
  AdminRefundsRefundsUser.fromJson(dynamic json):
  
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

    final AdminRefundsRefundsUser otherTyped = other as AdminRefundsRefundsUser;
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

  AdminRefundsRefundsUser({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminRefundsRefundsBooking {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final String? payMethod;
  final Timestamp? cancelledAt;
  final AdminRefundsRefundsBookingCourt court;
  AdminRefundsRefundsBooking.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  cancelledAt = json['cancelledAt'] == null ? null : Timestamp.fromJson(json['cancelledAt']),
  court = AdminRefundsRefundsBookingCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefundsBooking otherTyped = other as AdminRefundsRefundsBooking;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    payMethod == otherTyped.payMethod && 
    cancelledAt == otherTyped.cancelledAt && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, payMethod.hashCode, cancelledAt.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    if (cancelledAt != null) {
      json['cancelledAt'] = cancelledAt!.toJson();
    }
    json['court'] = court.toJson();
    return json;
  }

  AdminRefundsRefundsBooking({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    this.payMethod,
    this.cancelledAt,
    required this.court,
  });
}

@immutable
class AdminRefundsRefundsBookingCourt {
  final String name;
  AdminRefundsRefundsBookingCourt.fromJson(dynamic json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefundsBookingCourt otherTyped = other as AdminRefundsRefundsBookingCourt;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminRefundsRefundsBookingCourt({
    required this.name,
  });
}

@immutable
class AdminRefundsRefundsOpenPlayJoin {
  final String id;
  final AdminRefundsRefundsOpenPlayJoinOpenPlay openPlay;
  AdminRefundsRefundsOpenPlayJoin.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  openPlay = AdminRefundsRefundsOpenPlayJoinOpenPlay.fromJson(json['openPlay']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefundsOpenPlayJoin otherTyped = other as AdminRefundsRefundsOpenPlayJoin;
    return id == otherTyped.id && 
    openPlay == otherTyped.openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['openPlay'] = openPlay.toJson();
    return json;
  }

  AdminRefundsRefundsOpenPlayJoin({
    required this.id,
    required this.openPlay,
  });
}

@immutable
class AdminRefundsRefundsOpenPlayJoinOpenPlay {
  final DateTime date;
  final int startHour;
  final AdminRefundsRefundsOpenPlayJoinOpenPlayCourt court;
  AdminRefundsRefundsOpenPlayJoinOpenPlay.fromJson(dynamic json):
  
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  court = AdminRefundsRefundsOpenPlayJoinOpenPlayCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefundsOpenPlayJoinOpenPlay otherTyped = other as AdminRefundsRefundsOpenPlayJoinOpenPlay;
    return date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([date.hashCode, startHour.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['court'] = court.toJson();
    return json;
  }

  AdminRefundsRefundsOpenPlayJoinOpenPlay({
    required this.date,
    required this.startHour,
    required this.court,
  });
}

@immutable
class AdminRefundsRefundsOpenPlayJoinOpenPlayCourt {
  final String name;
  AdminRefundsRefundsOpenPlayJoinOpenPlayCourt.fromJson(dynamic json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsRefundsOpenPlayJoinOpenPlayCourt otherTyped = other as AdminRefundsRefundsOpenPlayJoinOpenPlayCourt;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminRefundsRefundsOpenPlayJoinOpenPlayCourt({
    required this.name,
  });
}

@immutable
class AdminRefundsData {
  final List<AdminRefundsRefunds> refunds;
  AdminRefundsData.fromJson(dynamic json):
  
  refunds = (json['refunds'] as List<dynamic>)
        .map((e) => AdminRefundsRefunds.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRefundsData otherTyped = other as AdminRefundsData;
    return refunds == otherTyped.refunds;
    
  }
  @override
  int get hashCode => refunds.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['refunds'] = refunds.map((e) => e.toJson()).toList();
    return json;
  }

  AdminRefundsData({
    required this.refunds,
  });
}

