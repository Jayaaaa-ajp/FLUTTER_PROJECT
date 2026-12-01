part of 'ember.dart';

class RescheduleBooking2VariablesBuilder {
  String id;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  int courtTotal;
  int total;

  final FirebaseDataConnect _dataConnect;
  RescheduleBooking2VariablesBuilder(this._dataConnect, {required  this.id,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.courtTotal,required  this.total,});
  Deserializer<RescheduleBooking2Data> dataDeserializer = (dynamic json)  => RescheduleBooking2Data.fromJson(jsonDecode(json));
  Serializer<RescheduleBooking2Variables> varsSerializer = (RescheduleBooking2Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<RescheduleBooking2Data, RescheduleBooking2Variables>> execute() {
    return ref().execute();
  }

  MutationRef<RescheduleBooking2Data, RescheduleBooking2Variables> ref() {
    RescheduleBooking2Variables vars= RescheduleBooking2Variables(id: id,courtId: courtId,date: date,h1: h1,h2: h2,courtTotal: courtTotal,total: total,);
    return _dataConnect.mutation("RescheduleBooking2", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class RescheduleBooking2BookingUpdate {
  final String id;
  RescheduleBooking2BookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking2BookingUpdate otherTyped = other as RescheduleBooking2BookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking2BookingUpdate({
    required this.id,
  });
}

@immutable
class RescheduleBooking2H1 {
  final String id;
  RescheduleBooking2H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking2H1 otherTyped = other as RescheduleBooking2H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking2H1({
    required this.id,
  });
}

@immutable
class RescheduleBooking2H2 {
  final String id;
  RescheduleBooking2H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking2H2 otherTyped = other as RescheduleBooking2H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RescheduleBooking2H2({
    required this.id,
  });
}

@immutable
class RescheduleBooking2Data {
  final RescheduleBooking2BookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final RescheduleBooking2H1 h1;
  final RescheduleBooking2H2 h2;
  RescheduleBooking2Data.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : RescheduleBooking2BookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  h1 = RescheduleBooking2H1.fromJson(json['h1']),
  h2 = RescheduleBooking2H2.fromJson(json['h2']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RescheduleBooking2Data otherTyped = other as RescheduleBooking2Data;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode, h1.hashCode, h2.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    return json;
  }

  RescheduleBooking2Data({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.h1,
    required this.h2,
  });
}

@immutable
class RescheduleBooking2Variables {
  final String id;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final int courtTotal;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  RescheduleBooking2Variables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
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

    final RescheduleBooking2Variables otherTyped = other as RescheduleBooking2Variables;
    return id == otherTyped.id && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    courtTotal == otherTyped.courtTotal && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, courtTotal.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['courtTotal'] = nativeToJson<int>(courtTotal);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  RescheduleBooking2Variables({
    required this.id,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.courtTotal,
    required this.total,
  });
}

