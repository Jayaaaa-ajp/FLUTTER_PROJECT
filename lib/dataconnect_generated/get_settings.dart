part of 'ember.dart';

class GetSettingsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetSettingsVariablesBuilder(this._dataConnect, );
  Deserializer<GetSettingsData> dataDeserializer = (dynamic json)  => GetSettingsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetSettingsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<GetSettingsData, void> ref() {
    
    return _dataConnect.query("GetSettings", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetSettingsSettings {
  final int rateMorning;
  final int rateMidday;
  final int rateAfternoon;
  final int rateEvening;
  final int openHour;
  final int closeHour;
  final int paddleFee;
  final int holdMinutes;
  final int maxHours;
  final int downPaymentPercent;
  final int openPlayPrice;
  final String? accountName;
  final String? gcashNumber;
  final String? mayaNumber;
  final String? bankName;
  final String? bankAccount;
  GetSettingsSettings.fromJson(dynamic json):
  
  rateMorning = nativeFromJson<int>(json['rateMorning']),
  rateMidday = nativeFromJson<int>(json['rateMidday']),
  rateAfternoon = nativeFromJson<int>(json['rateAfternoon']),
  rateEvening = nativeFromJson<int>(json['rateEvening']),
  openHour = nativeFromJson<int>(json['openHour']),
  closeHour = nativeFromJson<int>(json['closeHour']),
  paddleFee = nativeFromJson<int>(json['paddleFee']),
  holdMinutes = nativeFromJson<int>(json['holdMinutes']),
  maxHours = nativeFromJson<int>(json['maxHours']),
  downPaymentPercent = nativeFromJson<int>(json['downPaymentPercent']),
  openPlayPrice = nativeFromJson<int>(json['openPlayPrice']),
  accountName = json['accountName'] == null ? null : nativeFromJson<String>(json['accountName']),
  gcashNumber = json['gcashNumber'] == null ? null : nativeFromJson<String>(json['gcashNumber']),
  mayaNumber = json['mayaNumber'] == null ? null : nativeFromJson<String>(json['mayaNumber']),
  bankName = json['bankName'] == null ? null : nativeFromJson<String>(json['bankName']),
  bankAccount = json['bankAccount'] == null ? null : nativeFromJson<String>(json['bankAccount']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetSettingsSettings otherTyped = other as GetSettingsSettings;
    return rateMorning == otherTyped.rateMorning && 
    rateMidday == otherTyped.rateMidday && 
    rateAfternoon == otherTyped.rateAfternoon && 
    rateEvening == otherTyped.rateEvening && 
    openHour == otherTyped.openHour && 
    closeHour == otherTyped.closeHour && 
    paddleFee == otherTyped.paddleFee && 
    holdMinutes == otherTyped.holdMinutes && 
    maxHours == otherTyped.maxHours && 
    downPaymentPercent == otherTyped.downPaymentPercent && 
    openPlayPrice == otherTyped.openPlayPrice && 
    accountName == otherTyped.accountName && 
    gcashNumber == otherTyped.gcashNumber && 
    mayaNumber == otherTyped.mayaNumber && 
    bankName == otherTyped.bankName && 
    bankAccount == otherTyped.bankAccount;
    
  }
  @override
  int get hashCode => Object.hashAll([rateMorning.hashCode, rateMidday.hashCode, rateAfternoon.hashCode, rateEvening.hashCode, openHour.hashCode, closeHour.hashCode, paddleFee.hashCode, holdMinutes.hashCode, maxHours.hashCode, downPaymentPercent.hashCode, openPlayPrice.hashCode, accountName.hashCode, gcashNumber.hashCode, mayaNumber.hashCode, bankName.hashCode, bankAccount.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['rateMorning'] = nativeToJson<int>(rateMorning);
    json['rateMidday'] = nativeToJson<int>(rateMidday);
    json['rateAfternoon'] = nativeToJson<int>(rateAfternoon);
    json['rateEvening'] = nativeToJson<int>(rateEvening);
    json['openHour'] = nativeToJson<int>(openHour);
    json['closeHour'] = nativeToJson<int>(closeHour);
    json['paddleFee'] = nativeToJson<int>(paddleFee);
    json['holdMinutes'] = nativeToJson<int>(holdMinutes);
    json['maxHours'] = nativeToJson<int>(maxHours);
    json['downPaymentPercent'] = nativeToJson<int>(downPaymentPercent);
    json['openPlayPrice'] = nativeToJson<int>(openPlayPrice);
    if (accountName != null) {
      json['accountName'] = nativeToJson<String?>(accountName);
    }
    if (gcashNumber != null) {
      json['gcashNumber'] = nativeToJson<String?>(gcashNumber);
    }
    if (mayaNumber != null) {
      json['mayaNumber'] = nativeToJson<String?>(mayaNumber);
    }
    if (bankName != null) {
      json['bankName'] = nativeToJson<String?>(bankName);
    }
    if (bankAccount != null) {
      json['bankAccount'] = nativeToJson<String?>(bankAccount);
    }
    return json;
  }

  GetSettingsSettings({
    required this.rateMorning,
    required this.rateMidday,
    required this.rateAfternoon,
    required this.rateEvening,
    required this.openHour,
    required this.closeHour,
    required this.paddleFee,
    required this.holdMinutes,
    required this.maxHours,
    required this.downPaymentPercent,
    required this.openPlayPrice,
    this.accountName,
    this.gcashNumber,
    this.mayaNumber,
    this.bankName,
    this.bankAccount,
  });
}

@immutable
class GetSettingsData {
  final GetSettingsSettings? settings;
  GetSettingsData.fromJson(dynamic json):
  
  settings = json['settings'] == null ? null : GetSettingsSettings.fromJson(json['settings']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetSettingsData otherTyped = other as GetSettingsData;
    return settings == otherTyped.settings;
    
  }
  @override
  int get hashCode => settings.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (settings != null) {
      json['settings'] = settings!.toJson();
    }
    return json;
  }

  GetSettingsData({
    this.settings,
  });
}

