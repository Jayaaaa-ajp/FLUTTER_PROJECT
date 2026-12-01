part of 'ember.dart';

class AdminAnnounceAllVariablesBuilder {
  String title;
  String message;

  final FirebaseDataConnect _dataConnect;
  AdminAnnounceAllVariablesBuilder(this._dataConnect, {required  this.title,required  this.message,});
  Deserializer<AdminAnnounceAllData> dataDeserializer = (dynamic json)  => AdminAnnounceAllData.fromJson(jsonDecode(json));
  Serializer<AdminAnnounceAllVariables> varsSerializer = (AdminAnnounceAllVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminAnnounceAllData, AdminAnnounceAllVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminAnnounceAllData, AdminAnnounceAllVariables> ref() {
    AdminAnnounceAllVariables vars= AdminAnnounceAllVariables(title: title,message: message,);
    return _dataConnect.mutation("AdminAnnounceAll", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminAnnounceAllData {
  final int? execute_;
  AdminAnnounceAllData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnounceAllData otherTyped = other as AdminAnnounceAllData;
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

  AdminAnnounceAllData({
    this.execute_,
  });
}

@immutable
class AdminAnnounceAllVariables {
  final String title;
  final String message;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminAnnounceAllVariables.fromJson(Map<String, dynamic> json):
  
  title = nativeFromJson<String>(json['title']),
  message = nativeFromJson<String>(json['message']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnounceAllVariables otherTyped = other as AdminAnnounceAllVariables;
    return title == otherTyped.title && 
    message == otherTyped.message;
    
  }
  @override
  int get hashCode => Object.hashAll([title.hashCode, message.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['message'] = nativeToJson<String>(message);
    return json;
  }

  AdminAnnounceAllVariables({
    required this.title,
    required this.message,
  });
}

