part of 'ember.dart';

class AdminSavePricesVariablesBuilder {
  int rateMorning;
  int rateMidday;
  int rateAfternoon;
  int rateEvening;

  final FirebaseDataConnect _dataConnect;
  AdminSavePricesVariablesBuilder(this._dataConnect, {required  this.rateMorning,required  this.rateMidday,required  this.rateAfternoon,required  this.rateEvening,});
  Deserializer<AdminSavePricesData> dataDeserializer = (dynamic json)  => AdminSavePricesData.fromJson(jsonDecode(json));
  Serializer<AdminSavePricesVariables> varsSerializer = (AdminSavePricesVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminSavePricesData, AdminSavePricesVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminSavePricesData, AdminSavePricesVariables> ref() {
    AdminSavePricesVariables vars= AdminSavePricesVariables(rateMorning: rateMorning,rateMidday: rateMidday,rateAfternoon: rateAfternoon,rateEvening: rateEvening,);
    return _dataConnect.mutation("AdminSavePrices", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminSavePricesSettingsUpdate {
  final String id;
  AdminSavePricesSettingsUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePricesSettingsUpdate otherTyped = other as AdminSavePricesSettingsUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSavePricesSettingsUpdate({
    required this.id,
  });
}

@immutable
class AdminSavePricesData {
  final AdminSavePricesSettingsUpdate? settings_update;
  AdminSavePricesData.fromJson(dynamic json):
  
  settings_update = json['settings_update'] == null ? null : AdminSavePricesSettingsUpdate.fromJson(json['settings_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePricesData otherTyped = other as AdminSavePricesData;
    return settings_update == otherTyped.settings_update;
    
  }
  @override
  int get hashCode => settings_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (settings_update != null) {
      json['settings_update'] = settings_update!.toJson();
    }
    return json;
  }

  AdminSavePricesData({
    this.settings_update,
  });
}

@immutable
class AdminSavePricesVariables {
  final int rateMorning;
  final int rateMidday;
  final int rateAfternoon;
  final int rateEvening;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminSavePricesVariables.fromJson(Map<String, dynamic> json):
  
  rateMorning = nativeFromJson<int>(json['rateMorning']),
  rateMidday = nativeFromJson<int>(json['rateMidday']),
  rateAfternoon = nativeFromJson<int>(json['rateAfternoon']),
  rateEvening = nativeFromJson<int>(json['rateEvening']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePricesVariables otherTyped = other as AdminSavePricesVariables;
    return rateMorning == otherTyped.rateMorning && 
    rateMidday == otherTyped.rateMidday && 
    rateAfternoon == otherTyped.rateAfternoon && 
    rateEvening == otherTyped.rateEvening;
    
  }
  @override
  int get hashCode => Object.hashAll([rateMorning.hashCode, rateMidday.hashCode, rateAfternoon.hashCode, rateEvening.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['rateMorning'] = nativeToJson<int>(rateMorning);
    json['rateMidday'] = nativeToJson<int>(rateMidday);
    json['rateAfternoon'] = nativeToJson<int>(rateAfternoon);
    json['rateEvening'] = nativeToJson<int>(rateEvening);
    return json;
  }

  AdminSavePricesVariables({
    required this.rateMorning,
    required this.rateMidday,
    required this.rateAfternoon,
    required this.rateEvening,
  });
}

