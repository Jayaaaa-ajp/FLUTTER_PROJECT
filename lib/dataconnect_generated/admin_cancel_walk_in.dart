part of 'ember.dart';

class AdminCancelWalkInVariablesBuilder {
  String id;
  String reason;

  final FirebaseDataConnect _dataConnect;
  AdminCancelWalkInVariablesBuilder(this._dataConnect, {required  this.id,required  this.reason,});
  Deserializer<AdminCancelWalkInData> dataDeserializer = (dynamic json)  => AdminCancelWalkInData.fromJson(jsonDecode(json));
  Serializer<AdminCancelWalkInVariables> varsSerializer = (AdminCancelWalkInVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCancelWalkInData, AdminCancelWalkInVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCancelWalkInData, AdminCancelWalkInVariables> ref() {
    AdminCancelWalkInVariables vars= AdminCancelWalkInVariables(id: id,reason: reason,);
    return _dataConnect.mutation("AdminCancelWalkIn", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCancelWalkInBookingUpdate {
  final String id;
  AdminCancelWalkInBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelWalkInBookingUpdate otherTyped = other as AdminCancelWalkInBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelWalkInBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminCancelWalkInData {
  final AdminCancelWalkInBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  AdminCancelWalkInData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminCancelWalkInBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelWalkInData otherTyped = other as AdminCancelWalkInData;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    return json;
  }

  AdminCancelWalkInData({
    this.booking_update,
    required this.bookingHour_deleteMany,
  });
}

@immutable
class AdminCancelWalkInVariables {
  final String id;
  final String reason;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCancelWalkInVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  reason = nativeFromJson<String>(json['reason']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelWalkInVariables otherTyped = other as AdminCancelWalkInVariables;
    return id == otherTyped.id && 
    reason == otherTyped.reason;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, reason.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['reason'] = nativeToJson<String>(reason);
    return json;
  }

  AdminCancelWalkInVariables({
    required this.id,
    required this.reason,
  });
}

