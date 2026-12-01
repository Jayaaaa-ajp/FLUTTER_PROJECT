part of 'ember.dart';

class UpsertMeVariablesBuilder {
  String name;
  String email;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpsertMeVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  UpsertMeVariablesBuilder(this._dataConnect, {required  this.name,required  this.email,});
  Deserializer<UpsertMeData> dataDeserializer = (dynamic json)  => UpsertMeData.fromJson(jsonDecode(json));
  Serializer<UpsertMeVariables> varsSerializer = (UpsertMeVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpsertMeData, UpsertMeVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpsertMeData, UpsertMeVariables> ref() {
    UpsertMeVariables vars= UpsertMeVariables(name: name,email: email,phone: _phone,);
    return _dataConnect.mutation("UpsertMe", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpsertMeUserUpsert {
  final String id;
  UpsertMeUserUpsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertMeUserUpsert otherTyped = other as UpsertMeUserUpsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpsertMeUserUpsert({
    required this.id,
  });
}

@immutable
class UpsertMeData {
  final UpsertMeUserUpsert user_upsert;
  UpsertMeData.fromJson(dynamic json):
  
  user_upsert = UpsertMeUserUpsert.fromJson(json['user_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertMeData otherTyped = other as UpsertMeData;
    return user_upsert == otherTyped.user_upsert;
    
  }
  @override
  int get hashCode => user_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_upsert'] = user_upsert.toJson();
    return json;
  }

  UpsertMeData({
    required this.user_upsert,
  });
}

@immutable
class UpsertMeVariables {
  final String name;
  final String email;
  late final Optional<String>phone;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpsertMeVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']),
  email = nativeFromJson<String>(json['email']) {
  
  
  
  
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

    final UpsertMeVariables otherTyped = other as UpsertMeVariables;
    return name == otherTyped.name && 
    email == otherTyped.email && 
    phone == otherTyped.phone;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, email.hashCode, phone.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    json['email'] = nativeToJson<String>(email);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    return json;
  }

  UpsertMeVariables({
    required this.name,
    required this.email,
    required this.phone,
  });
}

