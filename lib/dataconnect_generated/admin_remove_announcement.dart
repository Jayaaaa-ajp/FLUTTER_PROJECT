part of 'ember.dart';

class AdminRemoveAnnouncementVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminRemoveAnnouncementVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminRemoveAnnouncementData> dataDeserializer = (dynamic json)  => AdminRemoveAnnouncementData.fromJson(jsonDecode(json));
  Serializer<AdminRemoveAnnouncementVariables> varsSerializer = (AdminRemoveAnnouncementVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminRemoveAnnouncementData, AdminRemoveAnnouncementVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminRemoveAnnouncementData, AdminRemoveAnnouncementVariables> ref() {
    AdminRemoveAnnouncementVariables vars= AdminRemoveAnnouncementVariables(id: id,);
    return _dataConnect.mutation("AdminRemoveAnnouncement", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminRemoveAnnouncementAnnouncementUpdate {
  final String id;
  AdminRemoveAnnouncementAnnouncementUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRemoveAnnouncementAnnouncementUpdate otherTyped = other as AdminRemoveAnnouncementAnnouncementUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminRemoveAnnouncementAnnouncementUpdate({
    required this.id,
  });
}

@immutable
class AdminRemoveAnnouncementData {
  final AdminRemoveAnnouncementAnnouncementUpdate? announcement_update;
  AdminRemoveAnnouncementData.fromJson(dynamic json):
  
  announcement_update = json['announcement_update'] == null ? null : AdminRemoveAnnouncementAnnouncementUpdate.fromJson(json['announcement_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRemoveAnnouncementData otherTyped = other as AdminRemoveAnnouncementData;
    return announcement_update == otherTyped.announcement_update;
    
  }
  @override
  int get hashCode => announcement_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (announcement_update != null) {
      json['announcement_update'] = announcement_update!.toJson();
    }
    return json;
  }

  AdminRemoveAnnouncementData({
    this.announcement_update,
  });
}

@immutable
class AdminRemoveAnnouncementVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminRemoveAnnouncementVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRemoveAnnouncementVariables otherTyped = other as AdminRemoveAnnouncementVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminRemoveAnnouncementVariables({
    required this.id,
  });
}

