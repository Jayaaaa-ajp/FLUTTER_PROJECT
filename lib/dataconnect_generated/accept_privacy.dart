part of 'ember.dart';

class AcceptPrivacyVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AcceptPrivacyVariablesBuilder(this._dataConnect, );
  Deserializer<AcceptPrivacyData> dataDeserializer = (dynamic json)  => AcceptPrivacyData.fromJson(jsonDecode(json));
  
  Future<OperationResult<AcceptPrivacyData, void>> execute() {
    return ref().execute();
  }

  MutationRef<AcceptPrivacyData, void> ref() {
    
    return _dataConnect.mutation("AcceptPrivacy", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AcceptPrivacyUserUpdate {
  final String id;
  AcceptPrivacyUserUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AcceptPrivacyUserUpdate otherTyped = other as AcceptPrivacyUserUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AcceptPrivacyUserUpdate({
    required this.id,
  });
}

@immutable
class AcceptPrivacyData {
  final AcceptPrivacyUserUpdate? user_update;
  AcceptPrivacyData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : AcceptPrivacyUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AcceptPrivacyData otherTyped = other as AcceptPrivacyData;
    return user_update == otherTyped.user_update;
    
  }
  @override
  int get hashCode => user_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user_update != null) {
      json['user_update'] = user_update!.toJson();
    }
    return json;
  }

  AcceptPrivacyData({
    this.user_update,
  });
}

