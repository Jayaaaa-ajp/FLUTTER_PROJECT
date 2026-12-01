part of 'ember.dart';

class UpdateProfileVariablesBuilder {
  String name;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpdateProfileVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  UpdateProfileVariablesBuilder(this._dataConnect, {required  this.name,});
  Deserializer<UpdateProfileData> dataDeserializer = (dynamic json)  => UpdateProfileData.fromJson(jsonDecode(json));
  Serializer<UpdateProfileVariables> varsSerializer = (UpdateProfileVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateProfileData, UpdateProfileVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateProfileData, UpdateProfileVariables> ref() {
    UpdateProfileVariables vars= UpdateProfileVariables(name: name,phone: _phone,);
    return _dataConnect.mutation("UpdateProfile", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateProfileUserUpdate {
  final String id;
  UpdateProfileUserUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateProfileUserUpdate otherTyped = other as UpdateProfileUserUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateProfileUserUpdate({
    required this.id,
  });
}

@immutable
class UpdateProfileData {
  final UpdateProfileUserUpdate? user_update;
  UpdateProfileData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : UpdateProfileUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateProfileData otherTyped = other as UpdateProfileData;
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

  UpdateProfileData({
    this.user_update,
  });
}

@immutable
class UpdateProfileVariables {
  final String name;
  late final Optional<String>phone;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateProfileVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']) {
  
  
  
    phone = Optional.optional(nativeFromJson, nativeToJson);
    phone.value = json['phone'] == null ? null : nativeFromJson<String>(json['phone']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateProfileVariables otherTyped = other as UpdateProfileVariables;
    return name == otherTyped.name && 
    phone == otherTyped.phone;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, phone.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    return json;
  }

  UpdateProfileVariables({
    required this.name,
    required this.phone,
  });
}

