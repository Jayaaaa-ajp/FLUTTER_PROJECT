part of 'ember.dart';

class AdminWalkIn1VariablesBuilder {
  String code;
  String courtId;
  DateTime date;
  int h1;
  String name;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);
  String payMethod;
  int total;

  final FirebaseDataConnect _dataConnect;  AdminWalkIn1VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  AdminWalkIn1VariablesBuilder(this._dataConnect, {required  this.code,required  this.courtId,required  this.date,required  this.h1,required  this.name,required  this.payMethod,required  this.total,});
  Deserializer<AdminWalkIn1Data> dataDeserializer = (dynamic json)  => AdminWalkIn1Data.fromJson(jsonDecode(json));
  Serializer<AdminWalkIn1Variables> varsSerializer = (AdminWalkIn1Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminWalkIn1Data, AdminWalkIn1Variables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminWalkIn1Data, AdminWalkIn1Variables> ref() {
    AdminWalkIn1Variables vars= AdminWalkIn1Variables(code: code,courtId: courtId,date: date,h1: h1,name: name,phone: _phone,payMethod: payMethod,total: total,);
    return _dataConnect.mutation("AdminWalkIn1", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminWalkIn1BookingInsert {
  final String id;
  AdminWalkIn1BookingInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn1BookingInsert otherTyped = other as AdminWalkIn1BookingInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn1BookingInsert({
    required this.id,
  });
}

@immutable
class AdminWalkIn1H1 {
  final String id;
  AdminWalkIn1H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn1H1 otherTyped = other as AdminWalkIn1H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn1H1({
    required this.id,
  });
}

@immutable
class AdminWalkIn1Data {
  final int bookingHour_deleteMany;
  final AdminWalkIn1BookingInsert booking_insert;
  final AdminWalkIn1H1 h1;
  AdminWalkIn1Data.fromJson(dynamic json):
  
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  booking_insert = AdminWalkIn1BookingInsert.fromJson(json['booking_insert']),
  h1 = AdminWalkIn1H1.fromJson(json['h1']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn1Data otherTyped = other as AdminWalkIn1Data;
    return bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    booking_insert == otherTyped.booking_insert && 
    h1 == otherTyped.h1;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHour_deleteMany.hashCode, booking_insert.hashCode, h1.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['booking_insert'] = booking_insert.toJson();
    json['h1'] = h1.toJson();
    return json;
  }

  AdminWalkIn1Data({
    required this.bookingHour_deleteMany,
    required this.booking_insert,
    required this.h1,
  });
}

@immutable
class AdminWalkIn1Variables {
  final String code;
  final String courtId;
  final DateTime date;
  final int h1;
  final String name;
  late final Optional<String>phone;
  final String payMethod;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminWalkIn1Variables.fromJson(Map<String, dynamic> json):
  
  code = nativeFromJson<String>(json['code']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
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

    final AdminWalkIn1Variables otherTyped = other as AdminWalkIn1Variables;
    return code == otherTyped.code && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    name == otherTyped.name && 
    phone == otherTyped.phone && 
    payMethod == otherTyped.payMethod && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, name.hashCode, phone.hashCode, payMethod.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['name'] = nativeToJson<String>(name);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    json['payMethod'] = nativeToJson<String>(payMethod);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  AdminWalkIn1Variables({
    required this.code,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.name,
    required this.phone,
    required this.payMethod,
    required this.total,
  });
}

