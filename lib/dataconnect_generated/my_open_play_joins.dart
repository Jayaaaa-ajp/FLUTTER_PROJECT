part of 'ember.dart';

class MyOpenPlayJoinsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyOpenPlayJoinsVariablesBuilder(this._dataConnect, );
  Deserializer<MyOpenPlayJoinsData> dataDeserializer = (dynamic json)  => MyOpenPlayJoinsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyOpenPlayJoinsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyOpenPlayJoinsData, void> ref() {
    
    return _dataConnect.query("MyOpenPlayJoins", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyOpenPlayJoinsOpenPlayJoins {
  final String id;
  final int heads;
  final int amount;
  final String? payMethod;
  final Timestamp createdAt;
  final MyOpenPlayJoinsOpenPlayJoinsOpenPlay openPlay;
  MyOpenPlayJoinsOpenPlayJoins.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  heads = nativeFromJson<int>(json['heads']),
  amount = nativeFromJson<int>(json['amount']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  openPlay = MyOpenPlayJoinsOpenPlayJoinsOpenPlay.fromJson(json['openPlay']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyOpenPlayJoinsOpenPlayJoins otherTyped = other as MyOpenPlayJoinsOpenPlayJoins;
    return id == otherTyped.id && 
    heads == otherTyped.heads && 
    amount == otherTyped.amount && 
    payMethod == otherTyped.payMethod && 
    createdAt == otherTyped.createdAt && 
    openPlay == otherTyped.openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, heads.hashCode, amount.hashCode, payMethod.hashCode, createdAt.hashCode, openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['heads'] = nativeToJson<int>(heads);
    json['amount'] = nativeToJson<int>(amount);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    json['createdAt'] = createdAt.toJson();
    json['openPlay'] = openPlay.toJson();
    return json;
  }

  MyOpenPlayJoinsOpenPlayJoins({
    required this.id,
    required this.heads,
    required this.amount,
    this.payMethod,
    required this.createdAt,
    required this.openPlay,
  });
}

@immutable
class MyOpenPlayJoinsOpenPlayJoinsOpenPlay {
  final String id;
  final DateTime date;
  final int startHour;
  final int hours;
  final String level;
  final String status;
  final MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt court;
  MyOpenPlayJoinsOpenPlayJoinsOpenPlay.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  level = nativeFromJson<String>(json['level']),
  status = nativeFromJson<String>(json['status']),
  court = MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyOpenPlayJoinsOpenPlayJoinsOpenPlay otherTyped = other as MyOpenPlayJoinsOpenPlayJoinsOpenPlay;
    return id == otherTyped.id && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    level == otherTyped.level && 
    status == otherTyped.status && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, level.hashCode, status.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['level'] = nativeToJson<String>(level);
    json['status'] = nativeToJson<String>(status);
    json['court'] = court.toJson();
    return json;
  }

  MyOpenPlayJoinsOpenPlayJoinsOpenPlay({
    required this.id,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.level,
    required this.status,
    required this.court,
  });
}

@immutable
class MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt {
  final String name;
  MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt.fromJson(dynamic json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt otherTyped = other as MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  MyOpenPlayJoinsOpenPlayJoinsOpenPlayCourt({
    required this.name,
  });
}

@immutable
class MyOpenPlayJoinsData {
  final List<MyOpenPlayJoinsOpenPlayJoins> openPlayJoins;
  MyOpenPlayJoinsData.fromJson(dynamic json):
  
  openPlayJoins = (json['openPlayJoins'] as List<dynamic>)
        .map((e) => MyOpenPlayJoinsOpenPlayJoins.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyOpenPlayJoinsData otherTyped = other as MyOpenPlayJoinsData;
    return openPlayJoins == otherTyped.openPlayJoins;
    
  }
  @override
  int get hashCode => openPlayJoins.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['openPlayJoins'] = openPlayJoins.map((e) => e.toJson()).toList();
    return json;
  }

  MyOpenPlayJoinsData({
    required this.openPlayJoins,
  });
}

