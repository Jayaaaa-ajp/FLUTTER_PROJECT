part of 'ember.dart';

class AdminUndoCheckInVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminUndoCheckInVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminUndoCheckInData> dataDeserializer = (dynamic json)  => AdminUndoCheckInData.fromJson(jsonDecode(json));
  Serializer<AdminUndoCheckInVariables> varsSerializer = (AdminUndoCheckInVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminUndoCheckInData, AdminUndoCheckInVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminUndoCheckInData, AdminUndoCheckInVariables> ref() {
    AdminUndoCheckInVariables vars= AdminUndoCheckInVariables(id: id,);
    return _dataConnect.mutation("AdminUndoCheckIn", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminUndoCheckInBookingUpdate {
  final String id;
  AdminUndoCheckInBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminUndoCheckInBookingUpdate otherTyped = other as AdminUndoCheckInBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminUndoCheckInBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminUndoCheckInData {
  final AdminUndoCheckInBookingUpdate? booking_update;
  AdminUndoCheckInData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminUndoCheckInBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminUndoCheckInData otherTyped = other as AdminUndoCheckInData;
    return booking_update == otherTyped.booking_update;
    
  }
  @override
  int get hashCode => booking_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    return json;
  }

  AdminUndoCheckInData({
    this.booking_update,
  });
}

@immutable
class AdminUndoCheckInVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminUndoCheckInVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminUndoCheckInVariables otherTyped = other as AdminUndoCheckInVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminUndoCheckInVariables({
    required this.id,
  });
}

