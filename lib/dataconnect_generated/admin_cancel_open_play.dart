part of 'ember.dart';

class AdminCancelOpenPlayVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminCancelOpenPlayVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminCancelOpenPlayData> dataDeserializer = (dynamic json)  => AdminCancelOpenPlayData.fromJson(jsonDecode(json));
  Serializer<AdminCancelOpenPlayVariables> varsSerializer = (AdminCancelOpenPlayVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCancelOpenPlayData, AdminCancelOpenPlayVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCancelOpenPlayData, AdminCancelOpenPlayVariables> ref() {
    AdminCancelOpenPlayVariables vars= AdminCancelOpenPlayVariables(id: id,);
    return _dataConnect.mutation("AdminCancelOpenPlay", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCancelOpenPlayData {
  final int? execute_;
  AdminCancelOpenPlayData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelOpenPlayData otherTyped = other as AdminCancelOpenPlayData;
    return execute_ == otherTyped.execute_;
    
  }
  @override
  int get hashCode => execute_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (execute_ != null) {
      json['_execute'] = nativeToJson<int?>(execute_);
    }
    return json;
  }

  AdminCancelOpenPlayData({
    this.execute_,
  });
}

@immutable
class AdminCancelOpenPlayVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCancelOpenPlayVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelOpenPlayVariables otherTyped = other as AdminCancelOpenPlayVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelOpenPlayVariables({
    required this.id,
  });
}

