part of 'ember.dart';

class AdminWalkIn2VariablesBuilder {
  String code;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  String name;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);
  String payMethod;
  int total;

  final FirebaseDataConnect _dataConnect;  AdminWalkIn2VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  AdminWalkIn2VariablesBuilder(this._dataConnect, {required  this.code,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.name,required  this.payMethod,required  this.total,});
  Deserializer<AdminWalkIn2Data> dataDeserializer = (dynamic json)  => AdminWalkIn2Data.fromJson(jsonDecode(json));
  Serializer<AdminWalkIn2Variables> varsSerializer = (AdminWalkIn2Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminWalkIn2Data, AdminWalkIn2Variables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminWalkIn2Data, AdminWalkIn2Variables> ref() {
    AdminWalkIn2Variables vars= AdminWalkIn2Variables(code: code,courtId: courtId,date: date,h1: h1,h2: h2,name: name,phone: _phone,payMethod: payMethod,total: total,);
    return _dataConnect.mutation("AdminWalkIn2", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminWalkIn2BookingInsert {
  final String id;
  AdminWalkIn2BookingInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn2BookingInsert otherTyped = other as AdminWalkIn2BookingInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn2BookingInsert({
    required this.id,
  });
}

@immutable
class AdminWalkIn2H1 {
  final String id;
  AdminWalkIn2H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn2H1 otherTyped = other as AdminWalkIn2H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn2H1({
    required this.id,
  });
}

@immutable
class AdminWalkIn2H2 {
  final String id;
  AdminWalkIn2H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn2H2 otherTyped = other as AdminWalkIn2H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn2H2({
    required this.id,
  });
}

@immutable
class AdminWalkIn2Data {
  final int bookingHour_deleteMany;
  final AdminWalkIn2BookingInsert booking_insert;
  final AdminWalkIn2H1 h1;
  final AdminWalkIn2H2 h2;
  AdminWalkIn2Data.fromJson(dynamic json):
  
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  booking_insert = AdminWalkIn2BookingInsert.fromJson(json['booking_insert']),
  h1 = AdminWalkIn2H1.fromJson(json['h1']),
  h2 = AdminWalkIn2H2.fromJson(json['h2']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn2Data otherTyped = other as AdminWalkIn2Data;
    return bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    booking_insert == otherTyped.booking_insert && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHour_deleteMany.hashCode, booking_insert.hashCode, h1.hashCode, h2.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['booking_insert'] = booking_insert.toJson();
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    return json;
  }

  AdminWalkIn2Data({
    required this.bookingHour_deleteMany,
    required this.booking_insert,
    required this.h1,
    required this.h2,
  });
}

@immutable
class AdminWalkIn2Variables {
  final String code;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final String name;
  late final Optional<String>phone;
  final String payMethod;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminWalkIn2Variables.fromJson(Map<String, dynamic> json):
  
  code = nativeFromJson<String>(json['code']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
  name = nativeFromJson<String>(json['name']),
  payMethod = nativeFromJson<String>(json['payMethod']),
  total = nativeFromJson<int>(json['total']) {
  
  
  
  
  
  
  
  
    phone = Optional.optional(nativeFromJson, nativeToJson);
    phone.value = json['phone'] == null ? null : nativeFromJson<String>(json['phone']);
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn2Variables otherTyped = other as AdminWalkIn2Variables;
    return code == otherTyped.code && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    name == otherTyped.name && 
    phone == otherTyped.phone && 
    payMethod == otherTyped.payMethod && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, name.hashCode, phone.hashCode, payMethod.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['name'] = nativeToJson<String>(name);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    json['payMethod'] = nativeToJson<String>(payMethod);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  AdminWalkIn2Variables({
    required this.code,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.name,
    required this.phone,
    required this.payMethod,
    required this.total,
  });
}

