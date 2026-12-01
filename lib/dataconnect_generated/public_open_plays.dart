part of 'ember.dart';

class PublicOpenPlaysVariablesBuilder {
  DateTime from;

  final FirebaseDataConnect _dataConnect;
  PublicOpenPlaysVariablesBuilder(this._dataConnect, {required  this.from,});
  Deserializer<PublicOpenPlaysData> dataDeserializer = (dynamic json)  => PublicOpenPlaysData.fromJson(jsonDecode(json));
  Serializer<PublicOpenPlaysVariables> varsSerializer = (PublicOpenPlaysVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<PublicOpenPlaysData, PublicOpenPlaysVariables>> execute() {
    return ref().execute();
  }

  QueryRef<PublicOpenPlaysData, PublicOpenPlaysVariables> ref() {
    PublicOpenPlaysVariables vars= PublicOpenPlaysVariables(from: from,);
    return _dataConnect.query("PublicOpenPlays", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class PublicOpenPlaysOpenPlays {
  final String id;
  final DateTime date;
  final int startHour;
  final int hours;
  final int maxPlayers;
  final String level;
  final int pricePerHead;
  final PublicOpenPlaysOpenPlaysCourt court;
  final List<PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay> openPlayJoins_on_openPlay;
  PublicOpenPlaysOpenPlays.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  maxPlayers = nativeFromJson<int>(json['maxPlayers']),
  level = nativeFromJson<String>(json['level']),
  pricePerHead = nativeFromJson<int>(json['pricePerHead']),
  court = PublicOpenPlaysOpenPlaysCourt.fromJson(json['court']),
  openPlayJoins_on_openPlay = (json['openPlayJoins_on_openPlay'] as List<dynamic>)
        .map((e) => PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicOpenPlaysOpenPlays otherTyped = other as PublicOpenPlaysOpenPlays;
    return id == otherTyped.id && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    maxPlayers == otherTyped.maxPlayers && 
    level == otherTyped.level && 
    pricePerHead == otherTyped.pricePerHead && 
    court == otherTyped.court && 
    openPlayJoins_on_openPlay == otherTyped.openPlayJoins_on_openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, maxPlayers.hashCode, level.hashCode, pricePerHead.hashCode, court.hashCode, openPlayJoins_on_openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['maxPlayers'] = nativeToJson<int>(maxPlayers);
    json['level'] = nativeToJson<String>(level);
    json['pricePerHead'] = nativeToJson<int>(pricePerHead);
    json['court'] = court.toJson();
    json['openPlayJoins_on_openPlay'] = openPlayJoins_on_openPlay.map((e) => e.toJson()).toList();
    return json;
  }

  PublicOpenPlaysOpenPlays({
    required this.id,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.maxPlayers,
    required this.level,
    required this.pricePerHead,
    required this.court,
    required this.openPlayJoins_on_openPlay,
  });
}

@immutable
class PublicOpenPlaysOpenPlaysCourt {
  final String id;
  final String name;
  PublicOpenPlaysOpenPlaysCourt.fromJson(dynamic json):
  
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

    final PublicOpenPlaysOpenPlaysCourt otherTyped = other as PublicOpenPlaysOpenPlaysCourt;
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

  PublicOpenPlaysOpenPlaysCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay {
  final int heads;
  PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay.fromJson(dynamic json):
  
  heads = nativeFromJson<int>(json['heads']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay otherTyped = other as PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay;
    return heads == otherTyped.heads;
    
  }
  @override
  int get hashCode => heads.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['heads'] = nativeToJson<int>(heads);
    return json;
  }

  PublicOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay({
    required this.heads,
  });
}

@immutable
class PublicOpenPlaysData {
  final List<PublicOpenPlaysOpenPlays> openPlays;
  PublicOpenPlaysData.fromJson(dynamic json):
  
  openPlays = (json['openPlays'] as List<dynamic>)
        .map((e) => PublicOpenPlaysOpenPlays.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicOpenPlaysData otherTyped = other as PublicOpenPlaysData;
    return openPlays == otherTyped.openPlays;
    
  }
  @override
  int get hashCode => openPlays.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['openPlays'] = openPlays.map((e) => e.toJson()).toList();
    return json;
  }

  PublicOpenPlaysData({
    required this.openPlays,
  });
}

@immutable
class PublicOpenPlaysVariables {
  final DateTime from;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  PublicOpenPlaysVariables.fromJson(Map<String, dynamic> json):
  
  from = nativeFromJson<DateTime>(json['from']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicOpenPlaysVariables otherTyped = other as PublicOpenPlaysVariables;
    return from == otherTyped.from;
    
  }
  @override
  int get hashCode => from.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['from'] = nativeToJson<DateTime>(from);
    return json;
  }

  PublicOpenPlaysVariables({
    required this.from,
  });
}

