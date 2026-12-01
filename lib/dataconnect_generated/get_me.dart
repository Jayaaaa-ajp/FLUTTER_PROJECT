part of 'ember.dart';

class GetMeVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMeVariablesBuilder(this._dataConnect, );
  Deserializer<GetMeData> dataDeserializer = (dynamic json)  => GetMeData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMeData, void>> execute() {
    return ref().execute();
  }

  QueryRef<GetMeData, void> ref() {
    
    return _dataConnect.query("GetMe", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMeUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final Timestamp? privacyAcceptedAt;
  final int reminderHours;
  final bool gameReminders;
  final bool courtUpdates;
  GetMeUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  email = nativeFromJson<String>(json['email']),
  phone = json['phone'] == null ? null : nativeFromJson<String>(json['phone']),
  role = nativeFromJson<String>(json['role']),
  privacyAcceptedAt = json['privacyAcceptedAt'] == null ? null : Timestamp.fromJson(json['privacyAcceptedAt']),
  reminderHours = nativeFromJson<int>(json['reminderHours']),
  gameReminders = nativeFromJson<bool>(json['gameReminders']),
  courtUpdates = nativeFromJson<bool>(json['courtUpdates']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMeUser otherTyped = other as GetMeUser;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    email == otherTyped.email && 
    phone == otherTyped.phone && 
    role == otherTyped.role && 
    privacyAcceptedAt == otherTyped.privacyAcceptedAt && 
    reminderHours == otherTyped.reminderHours && 
    gameReminders == otherTyped.gameReminders && 
    courtUpdates == otherTyped.courtUpdates;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, email.hashCode, phone.hashCode, role.hashCode, privacyAcceptedAt.hashCode, reminderHours.hashCode, gameReminders.hashCode, courtUpdates.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['email'] = nativeToJson<String>(email);
    if (phone != null) {
      json['phone'] = nativeToJson<String?>(phone);
    }
    json['role'] = nativeToJson<String>(role);
    if (privacyAcceptedAt != null) {
      json['privacyAcceptedAt'] = privacyAcceptedAt!.toJson();
    }
    json['reminderHours'] = nativeToJson<int>(reminderHours);
    json['gameReminders'] = nativeToJson<bool>(gameReminders);
    json['courtUpdates'] = nativeToJson<bool>(courtUpdates);
    return json;
  }

  GetMeUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.privacyAcceptedAt,
    required this.reminderHours,
    required this.gameReminders,
    required this.courtUpdates,
  });
}

@immutable
class GetMeData {
  final GetMeUser? user;
  GetMeData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : GetMeUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMeData otherTyped = other as GetMeData;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  GetMeData({
    this.user,
  });
}

