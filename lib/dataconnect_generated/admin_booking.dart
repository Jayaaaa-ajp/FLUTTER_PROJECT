part of 'ember.dart';

class AdminBookingVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminBookingVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminBookingData> dataDeserializer = (dynamic json)  => AdminBookingData.fromJson(jsonDecode(json));
  Serializer<AdminBookingVariables> varsSerializer = (AdminBookingVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminBookingData, AdminBookingVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminBookingData, AdminBookingVariables> ref() {
    AdminBookingVariables vars= AdminBookingVariables(id: id,);
    return _dataConnect.query("AdminBooking", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminBookingBooking {
  final String id;
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int players;
  final int paddles;
  final String? note;
  final int courtTotal;
  final int paddleTotal;
  final int total;
  final int amountPaid;
  final String payOption;
  final String status;
  final String? payMethod;
  final String? receiptNo;
  final String? receiptUrl;
  final Timestamp? receiptCheckedAt;
  final Timestamp? balancePaidAt;
  final bool lateNotice;
  final Timestamp? paidAt;
  final Timestamp? cancelledAt;
  final String? cancelReason;
  final Timestamp? checkedInAt;
  final Timestamp createdAt;
  final String source;
  final String? guestName;
  final String? guestPhone;
  final AdminBookingBookingCourt court;
  final AdminBookingBookingUser? user;
  AdminBookingBooking.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  players = nativeFromJson<int>(json['players']),
  paddles = nativeFromJson<int>(json['paddles']),
  note = json['note'] == null ? null : nativeFromJson<String>(json['note']),
  courtTotal = nativeFromJson<int>(json['courtTotal']),
  paddleTotal = nativeFromJson<int>(json['paddleTotal']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  payOption = nativeFromJson<String>(json['payOption']),
  status = nativeFromJson<String>(json['status']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  receiptNo = json['receiptNo'] == null ? null : nativeFromJson<String>(json['receiptNo']),
  receiptUrl = json['receiptUrl'] == null ? null : nativeFromJson<String>(json['receiptUrl']),
  receiptCheckedAt = json['receiptCheckedAt'] == null ? null : Timestamp.fromJson(json['receiptCheckedAt']),
  balancePaidAt = json['balancePaidAt'] == null ? null : Timestamp.fromJson(json['balancePaidAt']),
  lateNotice = nativeFromJson<bool>(json['lateNotice']),
  paidAt = json['paidAt'] == null ? null : Timestamp.fromJson(json['paidAt']),
  cancelledAt = json['cancelledAt'] == null ? null : Timestamp.fromJson(json['cancelledAt']),
  cancelReason = json['cancelReason'] == null ? null : nativeFromJson<String>(json['cancelReason']),
  checkedInAt = json['checkedInAt'] == null ? null : Timestamp.fromJson(json['checkedInAt']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  source = nativeFromJson<String>(json['source']),
  guestName = json['guestName'] == null ? null : nativeFromJson<String>(json['guestName']),
  guestPhone = json['guestPhone'] == null ? null : nativeFromJson<String>(json['guestPhone']),
  court = AdminBookingBookingCourt.fromJson(json['court']),
  user = json['user'] == null ? null : AdminBookingBookingUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingBooking otherTyped = other as AdminBookingBooking;
    return id == otherTyped.id && 
    code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    note == otherTyped.note && 
    courtTotal == otherTyped.courtTotal && 
    paddleTotal == otherTyped.paddleTotal && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    payOption == otherTyped.payOption && 
    status == otherTyped.status && 
    payMethod == otherTyped.payMethod && 
    receiptNo == otherTyped.receiptNo && 
    receiptUrl == otherTyped.receiptUrl && 
    receiptCheckedAt == otherTyped.receiptCheckedAt && 
    balancePaidAt == otherTyped.balancePaidAt && 
    lateNotice == otherTyped.lateNotice && 
    paidAt == otherTyped.paidAt && 
    cancelledAt == otherTyped.cancelledAt && 
    cancelReason == otherTyped.cancelReason && 
    checkedInAt == otherTyped.checkedInAt && 
    createdAt == otherTyped.createdAt && 
    source == otherTyped.source && 
    guestName == otherTyped.guestName && 
    guestPhone == otherTyped.guestPhone && 
    court == otherTyped.court && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, players.hashCode, paddles.hashCode, note.hashCode, courtTotal.hashCode, paddleTotal.hashCode, total.hashCode, amountPaid.hashCode, payOption.hashCode, status.hashCode, payMethod.hashCode, receiptNo.hashCode, receiptUrl.hashCode, receiptCheckedAt.hashCode, balancePaidAt.hashCode, lateNotice.hashCode, paidAt.hashCode, cancelledAt.hashCode, cancelReason.hashCode, checkedInAt.hashCode, createdAt.hashCode, source.hashCode, guestName.hashCode, guestPhone.hashCode, court.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['players'] = nativeToJson<int>(players);
    json['paddles'] = nativeToJson<int>(paddles);
    if (note != null) {
      json['note'] = nativeToJson<String?>(note);
    }
    json['courtTotal'] = nativeToJson<int>(courtTotal);
    json['paddleTotal'] = nativeToJson<int>(paddleTotal);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['payOption'] = nativeToJson<String>(payOption);
    json['status'] = nativeToJson<String>(status);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    if (receiptNo != null) {
      json['receiptNo'] = nativeToJson<String?>(receiptNo);
    }
    if (receiptUrl != null) {
      json['receiptUrl'] = nativeToJson<String?>(receiptUrl);
    }
    if (receiptCheckedAt != null) {
      json['receiptCheckedAt'] = receiptCheckedAt!.toJson();
    }
    if (balancePaidAt != null) {
      json['balancePaidAt'] = balancePaidAt!.toJson();
    }
    json['lateNotice'] = nativeToJson<bool>(lateNotice);
    if (paidAt != null) {
      json['paidAt'] = paidAt!.toJson();
    }
    if (cancelledAt != null) {
      json['cancelledAt'] = cancelledAt!.toJson();
    }
    if (cancelReason != null) {
      json['cancelReason'] = nativeToJson<String?>(cancelReason);
    }
    if (checkedInAt != null) {
      json['checkedInAt'] = checkedInAt!.toJson();
    }
    json['createdAt'] = createdAt.toJson();
    json['source'] = nativeToJson<String>(source);
    if (guestName != null) {
      json['guestName'] = nativeToJson<String?>(guestName);
    }
    if (guestPhone != null) {
      json['guestPhone'] = nativeToJson<String?>(guestPhone);
    }
    json['court'] = court.toJson();
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  AdminBookingBooking({
    required this.id,
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.players,
    required this.paddles,
    this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
    required this.amountPaid,
    required this.payOption,
    required this.status,
    this.payMethod,
    this.receiptNo,
    this.receiptUrl,
    this.receiptCheckedAt,
    this.balancePaidAt,
    required this.lateNotice,
    this.paidAt,
    this.cancelledAt,
    this.cancelReason,
    this.checkedInAt,
    required this.createdAt,
    required this.source,
    this.guestName,
    this.guestPhone,
    required this.court,
    this.user,
  });
}

@immutable
class AdminBookingBookingCourt {
  final String id;
  final String name;
  AdminBookingBookingCourt.fromJson(dynamic json):
  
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

    final AdminBookingBookingCourt otherTyped = other as AdminBookingBookingCourt;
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

  AdminBookingBookingCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminBookingBookingUser {
  final String id;
  final String name;
  final String? phone;
  final String email;
  AdminBookingBookingUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  phone = json['phone'] == null ? null : nativeFromJson<String>(json['phone']),
  email = nativeFromJson<String>(json['email']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingBookingUser otherTyped = other as AdminBookingBookingUser;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    phone == otherTyped.phone && 
    email == otherTyped.email;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, phone.hashCode, email.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (phone != null) {
      json['phone'] = nativeToJson<String?>(phone);
    }
    json['email'] = nativeToJson<String>(email);
    return json;
  }

  AdminBookingBookingUser({
    required this.id,
    required this.name,
    this.phone,
    required this.email,
  });
}

@immutable
class AdminBookingData {
  final AdminBookingBooking? booking;
  AdminBookingData.fromJson(dynamic json):
  
  booking = json['booking'] == null ? null : AdminBookingBooking.fromJson(json['booking']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingData otherTyped = other as AdminBookingData;
    return booking == otherTyped.booking;
    
  }
  @override
  int get hashCode => booking.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking != null) {
      json['booking'] = booking!.toJson();
    }
    return json;
  }

  AdminBookingData({
    this.booking,
  });
}

@immutable
class AdminBookingVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminBookingVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBookingVariables otherTyped = other as AdminBookingVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminBookingVariables({
    required this.id,
  });
}

