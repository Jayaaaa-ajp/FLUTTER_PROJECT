part of 'ember.dart';

class RescheduleBooking3VariablesBuilder {
  String id;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  int h3;
  int courtTotal;
  int total;

  final FirebaseDataConnect _dataConnect;
  RescheduleBooking3VariablesBuilder(this._dataConnect, {required  this.id,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.h3,required  this.courtTotal,required  this.total,});
  Deserializer<RescheduleBooking3Data> dataDeserializer = (dynamic json)  => RescheduleBooking3Data.fromJson(jsonDecode(json));
  Serializer<RescheduleBooking3Variables> varsSerializer = (RescheduleBooking3Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<RescheduleBooking3Data, RescheduleBooking3Variables>> execute() {
    return ref().execute();
  }

  MutationRef<RescheduleBooking3Data, RescheduleBooking3Variables> ref() {
    RescheduleBooking3Variables vars= RescheduleBooking3Variables(id: id,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,courtTotal: courtTotal,total: total,);
    return _dataConnect.mutation("RescheduleBooking3", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class RescheduleBooking3BookingUpdate {
  final String id;
  RescheduleBooking3BookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3BookingUpdate otherTyped = other as RescheduleBooking3BookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking3BookingUpdate({
    required this.id,
  });
}

@immutable
class RescheduleBooking3H1 {
  final String id;
  RescheduleBooking3H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3H1 otherTyped = other as RescheduleBooking3H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking3H1({
    required this.id,
  });
}

@immutable
class RescheduleBooking3H2 {
  final String id;
  RescheduleBooking3H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3H2 otherTyped = other as RescheduleBooking3H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking3H2({
    required this.id,
  });
}

@immutable
class RescheduleBooking3H3 {
  final String id;
  RescheduleBooking3H3.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3H3 otherTyped = other as RescheduleBooking3H3;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking3H3({
    required this.id,
  });
}

@immutable
class RescheduleBooking3Data {
  final RescheduleBooking3BookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final RescheduleBooking3H1 h1;
  final RescheduleBooking3H2 h2;
  final RescheduleBooking3H3 h3;
  RescheduleBooking3Data.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : RescheduleBooking3BookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  h1 = RescheduleBooking3H1.fromJson(json['h1']),
  h2 = RescheduleBooking3H2.fromJson(json['h2']),
  h3 = RescheduleBooking3H3.fromJson(json['h3']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3Data otherTyped = other as RescheduleBooking3Data;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode, h1.hashCode, h2.hashCode, h3.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    json['h3'] = h3.toJson();
    return json;
  }

  RescheduleBooking3Data({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.h1,
    required this.h2,
    required this.h3,
  });
}

@immutable
class RescheduleBooking3Variables {
  final String id;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final int h3;
  final int courtTotal;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  RescheduleBooking3Variables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
  h3 = nativeFromJson<int>(json['h3']),
  courtTotal = nativeFromJson<int>(json['courtTotal']),
  total = nativeFromJson<int>(json['total']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking3Variables otherTyped = other as RescheduleBooking3Variables;
    return id == otherTyped.id && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3 && 
    courtTotal == otherTyped.courtTotal && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, h3.hashCode, courtTotal.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['h3'] = nativeToJson<int>(h3);
    json['courtTotal'] = nativeToJson<int>(courtTotal);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  RescheduleBooking3Variables({
    required this.id,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.h3,
    required this.courtTotal,
    required this.total,
  });
}

