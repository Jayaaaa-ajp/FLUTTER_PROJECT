part of 'ember.dart';

class PublicQueueVariablesBuilder {
  DateTime date;

  final FirebaseDataConnect _dataConnect;
  PublicQueueVariablesBuilder(this._dataConnect, {required  this.date,});
  Deserializer<PublicQueueData> dataDeserializer = (dynamic json)  => PublicQueueData.fromJson(jsonDecode(json));
  Serializer<PublicQueueVariables> varsSerializer = (PublicQueueVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<PublicQueueData, PublicQueueVariables>> execute() {
    return ref().execute();
  }

  QueryRef<PublicQueueData, PublicQueueVariables> ref() {
    PublicQueueVariables vars= PublicQueueVariables(date: date,);
    return _dataConnect.query("PublicQueue", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class PublicQueueQueueEntries {
  final String id;
  final String name;
  final int hours;
  final Timestamp arrivedAt;
  PublicQueueQueueEntries.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  hours = nativeFromJson<int>(json['hours']),
  arrivedAt = Timestamp.fromJson(json['arrivedAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicQueueQueueEntries otherTyped = other as PublicQueueQueueEntries;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    hours == otherTyped.hours && 
    arrivedAt == otherTyped.arrivedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, hours.hashCode, arrivedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['hours'] = nativeToJson<int>(hours);
    json['arrivedAt'] = arrivedAt.toJson();
    return json;
  }

  PublicQueueQueueEntries({
    required this.id,
    required this.name,
    required this.hours,
    required this.arrivedAt,
  });
}

@immutable
class PublicQueueData {
  final List<PublicQueueQueueEntries> queueEntries;
  PublicQueueData.fromJson(dynamic json):
  
  queueEntries = (json['queueEntries'] as List<dynamic>)
        .map((e) => PublicQueueQueueEntries.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicQueueData otherTyped = other as PublicQueueData;
    return queueEntries == otherTyped.queueEntries;
    
  }
  @override
  int get hashCode => queueEntries.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['queueEntries'] = queueEntries.map((e) => e.toJson()).toList();
    return json;
  }

  PublicQueueData({
    required this.queueEntries,
  });
}

@immutable
class PublicQueueVariables {
  final DateTime date;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  PublicQueueVariables.fromJson(Map<String, dynamic> json):
  
  date = nativeFromJson<DateTime>(json['date']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final PublicQueueVariables otherTyped = other as PublicQueueVariables;
    return date == otherTyped.date;
    
  }
  @override
  int get hashCode => date.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    return json;
  }

  PublicQueueVariables({
    required this.date,
  });
}

