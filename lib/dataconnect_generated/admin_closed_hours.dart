part of 'ember.dart';

class AdminClosedHoursVariablesBuilder {
  DateTime from;

  final FirebaseDataConnect _dataConnect;
  AdminClosedHoursVariablesBuilder(this._dataConnect, {required  this.from,});
  Deserializer<AdminClosedHoursData> dataDeserializer = (dynamic json)  => AdminClosedHoursData.fromJson(jsonDecode(json));
  Serializer<AdminClosedHoursVariables> varsSerializer = (AdminClosedHoursVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminClosedHoursData, AdminClosedHoursVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminClosedHoursData, AdminClosedHoursVariables> ref() {
    AdminClosedHoursVariables vars= AdminClosedHoursVariables(from: from,);
    return _dataConnect.query("AdminClosedHours", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminClosedHoursBlockedHours {
  final String id;
  final DateTime date;
  final int hour;
  final String reason;
  final AdminClosedHoursBlockedHoursCourt court;
  final AdminClosedHoursBlockedHoursOpenPlay? openPlay;
  AdminClosedHoursBlockedHours.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  date = nativeFromJson<DateTime>(json['date']),
  hour = nativeFromJson<int>(json['hour']),
  reason = nativeFromJson<String>(json['reason']),
  court = AdminClosedHoursBlockedHoursCourt.fromJson(json['court']),
  openPlay = json['openPlay'] == null ? null : AdminClosedHoursBlockedHoursOpenPlay.fromJson(json['openPlay']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminClosedHoursBlockedHours otherTyped = other as AdminClosedHoursBlockedHours;
    return id == otherTyped.id && 
    date == otherTyped.date && 
    hour == otherTyped.hour && 
    reason == otherTyped.reason && 
    court == otherTyped.court && 
    openPlay == otherTyped.openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, date.hashCode, hour.hashCode, reason.hashCode, court.hashCode, openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['date'] = nativeToJson<DateTime>(date);
    json['hour'] = nativeToJson<int>(hour);
    json['reason'] = nativeToJson<String>(reason);
    json['court'] = court.toJson();
    if (openPlay != null) {
      json['openPlay'] = openPlay!.toJson();
    }
    return json;
  }

  AdminClosedHoursBlockedHours({
    required this.id,
    required this.date,
    required this.hour,
    required this.reason,
    required this.court,
    this.openPlay,
  });
}

@immutable
class AdminClosedHoursBlockedHoursCourt {
  final String id;
  final String name;
  AdminClosedHoursBlockedHoursCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminClosedHoursBlockedHoursCourt otherTyped = other as AdminClosedHoursBlockedHoursCourt;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminClosedHoursBlockedHoursCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminClosedHoursBlockedHoursOpenPlay {
  final String id;
  AdminClosedHoursBlockedHoursOpenPlay.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminClosedHoursBlockedHoursOpenPlay otherTyped = other as AdminClosedHoursBlockedHoursOpenPlay;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminClosedHoursBlockedHoursOpenPlay({
    required this.id,
  });
}

@immutable
class AdminClosedHoursData {
  final List<AdminClosedHoursBlockedHours> blockedHours;
  AdminClosedHoursData.fromJson(dynamic json):
  
  blockedHours = (json['blockedHours'] as List<dynamic>)
        .map((e) => AdminClosedHoursBlockedHours.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminClosedHoursData otherTyped = other as AdminClosedHoursData;
    return blockedHours == otherTyped.blockedHours;
    
  }
  @override
  int get hashCode => blockedHours.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['blockedHours'] = blockedHours.map((e) => e.toJson()).toList();
    return json;
  }

  AdminClosedHoursData({
    required this.blockedHours,
  });
}

@immutable
class AdminClosedHoursVariables {
  final DateTime from;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminClosedHoursVariables.fromJson(Map<String, dynamic> json):
  
  from = nativeFromJson<DateTime>(json['from']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminClosedHoursVariables otherTyped = other as AdminClosedHoursVariables;
    return from == otherTyped.from;
    
  }
  @override
  int get hashCode => from.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['from'] = nativeToJson<DateTime>(from);
    return json;
  }

  AdminClosedHoursVariables({
    required this.from,
  });
}

