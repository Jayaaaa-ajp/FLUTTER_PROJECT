part of 'ember.dart';

class AdminQueueSetStatusVariablesBuilder {
  String id;
  String status;

  final FirebaseDataConnect _dataConnect;
  AdminQueueSetStatusVariablesBuilder(this._dataConnect, {required  this.id,required  this.status,});
  Deserializer<AdminQueueSetStatusData> dataDeserializer = (dynamic json)  => AdminQueueSetStatusData.fromJson(jsonDecode(json));
  Serializer<AdminQueueSetStatusVariables> varsSerializer = (AdminQueueSetStatusVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminQueueSetStatusData, AdminQueueSetStatusVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminQueueSetStatusData, AdminQueueSetStatusVariables> ref() {
    AdminQueueSetStatusVariables vars= AdminQueueSetStatusVariables(id: id,status: status,);
    return _dataConnect.mutation("AdminQueueSetStatus", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminQueueSetStatusQueueEntryUpdate {
  final String id;
  AdminQueueSetStatusQueueEntryUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueSetStatusQueueEntryUpdate otherTyped = other as AdminQueueSetStatusQueueEntryUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminQueueSetStatusQueueEntryUpdate({
    required this.id,
  });
}

@immutable
class AdminQueueSetStatusData {
  final AdminQueueSetStatusQueueEntryUpdate? queueEntry_update;
  AdminQueueSetStatusData.fromJson(dynamic json):
  
  queueEntry_update = json['queueEntry_update'] == null ? null : AdminQueueSetStatusQueueEntryUpdate.fromJson(json['queueEntry_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueSetStatusData otherTyped = other as AdminQueueSetStatusData;
    return queueEntry_update == otherTyped.queueEntry_update;
    
  }
  @override
  int get hashCode => queueEntry_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (queueEntry_update != null) {
      json['queueEntry_update'] = queueEntry_update!.toJson();
    }
    return json;
  }

  AdminQueueSetStatusData({
    this.queueEntry_update,
  });
}

@immutable
class AdminQueueSetStatusVariables {
  final String id;
  final String status;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminQueueSetStatusVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  status = nativeFromJson<String>(json['status']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueSetStatusVariables otherTyped = other as AdminQueueSetStatusVariables;
    return id == otherTyped.id && 
    status == otherTyped.status;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, status.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['status'] = nativeToJson<String>(status);
    return json;
  }

  AdminQueueSetStatusVariables({
    required this.id,
    required this.status,
  });
}

