part of 'ember.dart';

class AdminSetOpenPlayPriceVariablesBuilder {
  int price;

  final FirebaseDataConnect _dataConnect;
  AdminSetOpenPlayPriceVariablesBuilder(this._dataConnect, {required  this.price,});
  Deserializer<AdminSetOpenPlayPriceData> dataDeserializer = (dynamic json)  => AdminSetOpenPlayPriceData.fromJson(jsonDecode(json));
  Serializer<AdminSetOpenPlayPriceVariables> varsSerializer = (AdminSetOpenPlayPriceVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminSetOpenPlayPriceData, AdminSetOpenPlayPriceVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminSetOpenPlayPriceData, AdminSetOpenPlayPriceVariables> ref() {
    AdminSetOpenPlayPriceVariables vars= AdminSetOpenPlayPriceVariables(price: price,);
    return _dataConnect.mutation("AdminSetOpenPlayPrice", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminSetOpenPlayPriceSettingsUpdate {
  final String id;
  AdminSetOpenPlayPriceSettingsUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetOpenPlayPriceSettingsUpdate otherTyped = other as AdminSetOpenPlayPriceSettingsUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSetOpenPlayPriceSettingsUpdate({
    required this.id,
  });
}

@immutable
class AdminSetOpenPlayPriceData {
  final AdminSetOpenPlayPriceSettingsUpdate? settings_update;
  AdminSetOpenPlayPriceData.fromJson(dynamic json):
  
  settings_update = json['settings_update'] == null ? null : AdminSetOpenPlayPriceSettingsUpdate.fromJson(json['settings_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetOpenPlayPriceData otherTyped = other as AdminSetOpenPlayPriceData;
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

  AdminSetOpenPlayPriceData({
    this.settings_update,
  });
}

@immutable
class AdminSetOpenPlayPriceVariables {
  final int price;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminSetOpenPlayPriceVariables.fromJson(Map<String, dynamic> json):
  
  price = nativeFromJson<int>(json['price']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetOpenPlayPriceVariables otherTyped = other as AdminSetOpenPlayPriceVariables;
    return price == otherTyped.price;
    
  }
  @override
  int get hashCode => price.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['price'] = nativeToJson<int>(price);
    return json;
  }

  AdminSetOpenPlayPriceVariables({
    required this.price,
  });
}

