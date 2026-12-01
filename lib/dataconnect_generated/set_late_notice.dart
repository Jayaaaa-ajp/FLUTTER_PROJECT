part of 'ember.dart';

class SetLateNoticeVariablesBuilder {
  String id;
  bool late;

  final FirebaseDataConnect _dataConnect;
  SetLateNoticeVariablesBuilder(this._dataConnect, {required  this.id,required  this.late,});
  Deserializer<SetLateNoticeData> dataDeserializer = (dynamic json)  => SetLateNoticeData.fromJson(jsonDecode(json));
  Serializer<SetLateNoticeVariables> varsSerializer = (SetLateNoticeVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetLateNoticeData, SetLateNoticeVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetLateNoticeData, SetLateNoticeVariables> ref() {
    SetLateNoticeVariables vars= SetLateNoticeVariables(id: id,late: late,);
    return _dataConnect.mutation("SetLateNotice", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetLateNoticeBookingUpdate {
  final String id;
  SetLateNoticeBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetLateNoticeBookingUpdate otherTyped = other as SetLateNoticeBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SetLateNoticeBookingUpdate({
    required this.id,
  });
}

@immutable
class SetLateNoticeData {
  final SetLateNoticeBookingUpdate? booking_update;
  SetLateNoticeData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : SetLateNoticeBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetLateNoticeData otherTyped = other as SetLateNoticeData;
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

  SetLateNoticeData({
    this.booking_update,
  });
}

@immutable
class SetLateNoticeVariables {
  final String id;
  final bool late;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetLateNoticeVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  late = nativeFromJson<bool>(json['late']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetLateNoticeVariables otherTyped = other as SetLateNoticeVariables;
    return id == otherTyped.id && 
    late == otherTyped.late;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, late.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['late'] = nativeToJson<bool>(late);
    return json;
  }

  SetLateNoticeVariables({
    required this.id,
    required this.late,
  });
}

