part of 'ember.dart';

class AdminSavePaymentAccountsVariablesBuilder {
  Optional<String> _accountName = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _gcashNumber = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _mayaNumber = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _bankName = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _bankAccount = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
  AdminSavePaymentAccountsVariablesBuilder accountName(String? t) {
   _accountName.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder gcashNumber(String? t) {
   _gcashNumber.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder mayaNumber(String? t) {
   _mayaNumber.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder bankName(String? t) {
   _bankName.value = t;
   return this;
  }
  AdminSavePaymentAccountsVariablesBuilder bankAccount(String? t) {
   _bankAccount.value = t;
   return this;
  }

  AdminSavePaymentAccountsVariablesBuilder(this._dataConnect, );
  Deserializer<AdminSavePaymentAccountsData> dataDeserializer = (dynamic json)  => AdminSavePaymentAccountsData.fromJson(jsonDecode(json));
  Serializer<AdminSavePaymentAccountsVariables> varsSerializer = (AdminSavePaymentAccountsVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminSavePaymentAccountsData, AdminSavePaymentAccountsVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminSavePaymentAccountsData, AdminSavePaymentAccountsVariables> ref() {
    AdminSavePaymentAccountsVariables vars= AdminSavePaymentAccountsVariables(accountName: _accountName,gcashNumber: _gcashNumber,mayaNumber: _mayaNumber,bankName: _bankName,bankAccount: _bankAccount,);
    return _dataConnect.mutation("AdminSavePaymentAccounts", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminSavePaymentAccountsSettingsUpdate {
  final String id;
  AdminSavePaymentAccountsSettingsUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePaymentAccountsSettingsUpdate otherTyped = other as AdminSavePaymentAccountsSettingsUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSavePaymentAccountsSettingsUpdate({
    required this.id,
  });
}

@immutable
class AdminSavePaymentAccountsData {
  final AdminSavePaymentAccountsSettingsUpdate? settings_update;
  AdminSavePaymentAccountsData.fromJson(dynamic json):
  
  settings_update = json['settings_update'] == null ? null : AdminSavePaymentAccountsSettingsUpdate.fromJson(json['settings_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePaymentAccountsData otherTyped = other as AdminSavePaymentAccountsData;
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

  AdminSavePaymentAccountsData({
    this.settings_update,
  });
}

@immutable
class AdminSavePaymentAccountsVariables {
  late final Optional<String>accountName;
  late final Optional<String>gcashNumber;
  late final Optional<String>mayaNumber;
  late final Optional<String>bankName;
  late final Optional<String>bankAccount;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminSavePaymentAccountsVariables.fromJson(Map<String, dynamic> json) {
  
  
    accountName = Optional.optional(nativeFromJson, nativeToJson);
    accountName.value = json['accountName'] == null ? null : nativeFromJson<String>(json['accountName']);
  
  
    gcashNumber = Optional.optional(nativeFromJson, nativeToJson);
    gcashNumber.value = json['gcashNumber'] == null ? null : nativeFromJson<String>(json['gcashNumber']);
  
  
    mayaNumber = Optional.optional(nativeFromJson, nativeToJson);
    mayaNumber.value = json['mayaNumber'] == null ? null : nativeFromJson<String>(json['mayaNumber']);
  
  
    bankName = Optional.optional(nativeFromJson, nativeToJson);
    bankName.value = json['bankName'] == null ? null : nativeFromJson<String>(json['bankName']);
  
  
    bankAccount = Optional.optional(nativeFromJson, nativeToJson);
    bankAccount.value = json['bankAccount'] == null ? null : nativeFromJson<String>(json['bankAccount']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSavePaymentAccountsVariables otherTyped = other as AdminSavePaymentAccountsVariables;
    return accountName == otherTyped.accountName && 
    gcashNumber == otherTyped.gcashNumber && 
    mayaNumber == otherTyped.mayaNumber && 
    bankName == otherTyped.bankName && 
    bankAccount == otherTyped.bankAccount;
    
  }
  @override
  int get hashCode => Object.hashAll([accountName.hashCode, gcashNumber.hashCode, mayaNumber.hashCode, bankName.hashCode, bankAccount.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(accountName.state == OptionalState.set) {
      json['accountName'] = accountName.toJson();
    }
    if(gcashNumber.state == OptionalState.set) {
      json['gcashNumber'] = gcashNumber.toJson();
    }
    if(mayaNumber.state == OptionalState.set) {
      json['mayaNumber'] = mayaNumber.toJson();
    }
    if(bankName.state == OptionalState.set) {
      json['bankName'] = bankName.toJson();
    }
    if(bankAccount.state == OptionalState.set) {
      json['bankAccount'] = bankAccount.toJson();
    }
    return json;
  }

  AdminSavePaymentAccountsVariables({
    required this.accountName,
    required this.gcashNumber,
    required this.mayaNumber,
    required this.bankName,
    required this.bankAccount,
  });
}

