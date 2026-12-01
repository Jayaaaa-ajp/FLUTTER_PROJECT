part of 'ember.dart';

class UpdateNotificationPrefsVariablesBuilder {
  int reminderHours;
  bool gameReminders;
  bool courtUpdates;

  final FirebaseDataConnect _dataConnect;
  UpdateNotificationPrefsVariablesBuilder(this._dataConnect, {required  this.reminderHours,required  this.gameReminders,required  this.courtUpdates,});
  Deserializer<UpdateNotificationPrefsData> dataDeserializer = (dynamic json)  => UpdateNotificationPrefsData.fromJson(jsonDecode(json));
  Serializer<UpdateNotificationPrefsVariables> varsSerializer = (UpdateNotificationPrefsVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateNotificationPrefsData, UpdateNotificationPrefsVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateNotificationPrefsData, UpdateNotificationPrefsVariables> ref() {
    UpdateNotificationPrefsVariables vars= UpdateNotificationPrefsVariables(reminderHours: reminderHours,gameReminders: gameReminders,courtUpdates: courtUpdates,);
    return _dataConnect.mutation("UpdateNotificationPrefs", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateNotificationPrefsUserUpdate {
  final String id;
  UpdateNotificationPrefsUserUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateNotificationPrefsUserUpdate otherTyped = other as UpdateNotificationPrefsUserUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateNotificationPrefsUserUpdate({
    required this.id,
  });
}

@immutable
class UpdateNotificationPrefsData {
  final UpdateNotificationPrefsUserUpdate? user_update;
  UpdateNotificationPrefsData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : UpdateNotificationPrefsUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateNotificationPrefsData otherTyped = other as UpdateNotificationPrefsData;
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

  UpdateNotificationPrefsData({
    this.user_update,
  });
}

@immutable
class UpdateNotificationPrefsVariables {
  final int reminderHours;
  final bool gameReminders;
  final bool courtUpdates;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateNotificationPrefsVariables.fromJson(Map<String, dynamic> json):
  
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

    final UpdateNotificationPrefsVariables otherTyped = other as UpdateNotificationPrefsVariables;
    return reminderHours == otherTyped.reminderHours && 
    gameReminders == otherTyped.gameReminders && 
    courtUpdates == otherTyped.courtUpdates;
    
  }
  @override
  int get hashCode => Object.hashAll([reminderHours.hashCode, gameReminders.hashCode, courtUpdates.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['reminderHours'] = nativeToJson<int>(reminderHours);
    json['gameReminders'] = nativeToJson<bool>(gameReminders);
    json['courtUpdates'] = nativeToJson<bool>(courtUpdates);
    return json;
  }

  UpdateNotificationPrefsVariables({
    required this.reminderHours,
    required this.gameReminders,
    required this.courtUpdates,
  });
}

