part of 'ember.dart';

class AdminCheckInVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminCheckInVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminCheckInData> dataDeserializer = (dynamic json)  => AdminCheckInData.fromJson(jsonDecode(json));
  Serializer<AdminCheckInVariables> varsSerializer = (AdminCheckInVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCheckInData, AdminCheckInVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCheckInData, AdminCheckInVariables> ref() {
    AdminCheckInVariables vars= AdminCheckInVariables(id: id,);
    return _dataConnect.mutation("AdminCheckIn", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCheckInBookingUpdate {
  final String id;
  AdminCheckInBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCheckInBookingUpdate otherTyped = other as AdminCheckInBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCheckInBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminCheckInData {
  final AdminCheckInBookingUpdate? booking_update;
  AdminCheckInData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminCheckInBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCheckInData otherTyped = other as AdminCheckInData;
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

  AdminCheckInData({
    this.booking_update,
  });
}

@immutable
class AdminCheckInVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCheckInVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCheckInVariables otherTyped = other as AdminCheckInVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCheckInVariables({
    required this.id,
  });
}

