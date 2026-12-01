part of 'ember.dart';

class AdminOpenPlaysVariablesBuilder {
  DateTime from;

  final FirebaseDataConnect _dataConnect;
  AdminOpenPlaysVariablesBuilder(this._dataConnect, {required  this.from,});
  Deserializer<AdminOpenPlaysData> dataDeserializer = (dynamic json)  => AdminOpenPlaysData.fromJson(jsonDecode(json));
  Serializer<AdminOpenPlaysVariables> varsSerializer = (AdminOpenPlaysVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminOpenPlaysData, AdminOpenPlaysVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminOpenPlaysData, AdminOpenPlaysVariables> ref() {
    AdminOpenPlaysVariables vars= AdminOpenPlaysVariables(from: from,);
    return _dataConnect.query("AdminOpenPlays", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminOpenPlaysOpenPlays {
  final String id;
  final DateTime date;
  final int startHour;
  final int hours;
  final int maxPlayers;
  final String level;
  final int pricePerHead;
  final AdminOpenPlaysOpenPlaysCourt court;
  final List<AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay> openPlayJoins_on_openPlay;
  AdminOpenPlaysOpenPlays.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  maxPlayers = nativeFromJson<int>(json['maxPlayers']),
  level = nativeFromJson<String>(json['level']),
  pricePerHead = nativeFromJson<int>(json['pricePerHead']),
  court = AdminOpenPlaysOpenPlaysCourt.fromJson(json['court']),
  openPlayJoins_on_openPlay = (json['openPlayJoins_on_openPlay'] as List<dynamic>)
        .map((e) => AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminOpenPlaysOpenPlays otherTyped = other as AdminOpenPlaysOpenPlays;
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

  AdminOpenPlaysOpenPlays({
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
class AdminOpenPlaysOpenPlaysCourt {
  final String id;
  final String name;
  AdminOpenPlaysOpenPlaysCourt.fromJson(dynamic json):
  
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

    final AdminOpenPlaysOpenPlaysCourt otherTyped = other as AdminOpenPlaysOpenPlaysCourt;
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

  AdminOpenPlaysOpenPlaysCourt({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay {
  final String id;
  final int heads;
  final int amount;
  final AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser user;
  AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  heads = nativeFromJson<int>(json['heads']),
  amount = nativeFromJson<int>(json['amount']),
  user = AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay otherTyped = other as AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay;
    return id == otherTyped.id && 
    heads == otherTyped.heads && 
    amount == otherTyped.amount && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, heads.hashCode, amount.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['heads'] = nativeToJson<int>(heads);
    json['amount'] = nativeToJson<int>(amount);
    json['user'] = user.toJson();
    return json;
  }

  AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlay({
    required this.id,
    required this.heads,
    required this.amount,
    required this.user,
  });
}

@immutable
class AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser {
  final String name;
  AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser.fromJson(dynamic json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser otherTyped = other as AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminOpenPlaysOpenPlaysOpenPlayJoinsOnOpenPlayUser({
    required this.name,
  });
}

@immutable
class AdminOpenPlaysData {
  final List<AdminOpenPlaysOpenPlays> openPlays;
  AdminOpenPlaysData.fromJson(dynamic json):
  
  openPlays = (json['openPlays'] as List<dynamic>)
        .map((e) => AdminOpenPlaysOpenPlays.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminOpenPlaysData otherTyped = other as AdminOpenPlaysData;
    return openPlays == otherTyped.openPlays;
    
  }
  @override
  int get hashCode => openPlays.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['openPlays'] = openPlays.map((e) => e.toJson()).toList();
    return json;
  }

  AdminOpenPlaysData({
    required this.openPlays,
  });
}

@immutable
class AdminOpenPlaysVariables {
  final DateTime from;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminOpenPlaysVariables.fromJson(Map<String, dynamic> json):
  
  from = nativeFromJson<DateTime>(json['from']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminOpenPlaysVariables otherTyped = other as AdminOpenPlaysVariables;
    return from == otherTyped.from;
    
  }
  @override
  int get hashCode => from.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['from'] = nativeToJson<DateTime>(from);
    return json;
  }

  AdminOpenPlaysVariables({
    required this.from,
  });
}

