part of 'ember.dart';

class AdminWalkIn3VariablesBuilder {
  String code;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  int h3;
  String name;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);
  String payMethod;
  int total;

  final FirebaseDataConnect _dataConnect;  AdminWalkIn3VariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  AdminWalkIn3VariablesBuilder(this._dataConnect, {required  this.code,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.h3,required  this.name,required  this.payMethod,required  this.total,});
  Deserializer<AdminWalkIn3Data> dataDeserializer = (dynamic json)  => AdminWalkIn3Data.fromJson(jsonDecode(json));
  Serializer<AdminWalkIn3Variables> varsSerializer = (AdminWalkIn3Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminWalkIn3Data, AdminWalkIn3Variables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminWalkIn3Data, AdminWalkIn3Variables> ref() {
    AdminWalkIn3Variables vars= AdminWalkIn3Variables(code: code,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,name: name,phone: _phone,payMethod: payMethod,total: total,);
    return _dataConnect.mutation("AdminWalkIn3", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminWalkIn3BookingInsert {
  final String id;
  AdminWalkIn3BookingInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn3BookingInsert otherTyped = other as AdminWalkIn3BookingInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn3BookingInsert({
    required this.id,
  });
}

@immutable
class AdminWalkIn3H1 {
  final String id;
  AdminWalkIn3H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn3H1 otherTyped = other as AdminWalkIn3H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn3H1({
    required this.id,
  });
}

@immutable
class AdminWalkIn3H2 {
  final String id;
  AdminWalkIn3H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn3H2 otherTyped = other as AdminWalkIn3H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn3H2({
    required this.id,
  });
}

@immutable
class AdminWalkIn3H3 {
  final String id;
  AdminWalkIn3H3.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn3H3 otherTyped = other as AdminWalkIn3H3;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminWalkIn3H3({
    required this.id,
  });
}

@immutable
class AdminWalkIn3Data {
  final int bookingHour_deleteMany;
  final AdminWalkIn3BookingInsert booking_insert;
  final AdminWalkIn3H1 h1;
  final AdminWalkIn3H2 h2;
  final AdminWalkIn3H3 h3;
  AdminWalkIn3Data.fromJson(dynamic json):
  
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  booking_insert = AdminWalkIn3BookingInsert.fromJson(json['booking_insert']),
  h1 = AdminWalkIn3H1.fromJson(json['h1']),
  h2 = AdminWalkIn3H2.fromJson(json['h2']),
  h3 = AdminWalkIn3H3.fromJson(json['h3']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminWalkIn3Data otherTyped = other as AdminWalkIn3Data;
    return bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    booking_insert == otherTyped.booking_insert && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHour_deleteMany.hashCode, booking_insert.hashCode, h1.hashCode, h2.hashCode, h3.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['booking_insert'] = booking_insert.toJson();
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    json['h3'] = h3.toJson();
    return json;
  }

  AdminWalkIn3Data({
    required this.bookingHour_deleteMany,
    required this.booking_insert,
    required this.h1,
    required this.h2,
    required this.h3,
  });
}

@immutable
class AdminWalkIn3Variables {
  final String code;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final int h3;
  final String name;
  late final Optional<String>phone;
  final String payMethod;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminWalkIn3Variables.fromJson(Map<String, dynamic> json):
  
  code = nativeFromJson<String>(json['code']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
  h3 = nativeFromJson<int>(json['h3']),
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

    final AdminWalkIn3Variables otherTyped = other as AdminWalkIn3Variables;
    return code == otherTyped.code && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3 && 
    name == otherTyped.name && 
    phone == otherTyped.phone && 
    payMethod == otherTyped.payMethod && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, h3.hashCode, name.hashCode, phone.hashCode, payMethod.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['h3'] = nativeToJson<int>(h3);
    json['name'] = nativeToJson<String>(name);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    json['payMethod'] = nativeToJson<String>(payMethod);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  AdminWalkIn3Variables({
    required this.code,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.h3,
    required this.name,
    required this.phone,
    required this.payMethod,
    required this.total,
  });
}

