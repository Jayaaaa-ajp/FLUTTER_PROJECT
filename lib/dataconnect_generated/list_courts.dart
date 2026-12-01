part of 'ember.dart';

class ListCourtsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListCourtsVariablesBuilder(this._dataConnect, );
  Deserializer<ListCourtsData> dataDeserializer = (dynamic json)  => ListCourtsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListCourtsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<ListCourtsData, void> ref() {
    
    return _dataConnect.query("ListCourts", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListCourtsCourts {
  final String id;
  final int number;
  final String name;
  final String description;
  final String? details;
  ListCourtsCourts.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  number = nativeFromJson<int>(json['number']),
  name = nativeFromJson<String>(json['name']),
  description = nativeFromJson<String>(json['description']),
  details = json['details'] == null ? null : nativeFromJson<String>(json['details']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListCourtsCourts otherTyped = other as ListCourtsCourts;
    return id == otherTyped.id && 
    number == otherTyped.number && 
    name == otherTyped.name && 
    description == otherTyped.description && 
    details == otherTyped.details;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, number.hashCode, name.hashCode, description.hashCode, details.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['number'] = nativeToJson<int>(number);
    json['name'] = nativeToJson<String>(name);
    json['description'] = nativeToJson<String>(description);
    if (details != null) {
      json['details'] = nativeToJson<String?>(details);
    }
    return json;
  }

  ListCourtsCourts({
    required this.id,
    required this.number,
    required this.name,
    required this.description,
    this.details,
  });
}

@immutable
class ListCourtsData {
  final List<ListCourtsCourts> courts;
  ListCourtsData.fromJson(dynamic json):
  
  courts = (json['courts'] as List<dynamic>)
        .map((e) => ListCourtsCourts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListCourtsData otherTyped = other as ListCourtsData;
    return courts == otherTyped.courts;
    
  }
  @override
  int get hashCode => courts.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['courts'] = courts.map((e) => e.toJson()).toList();
    return json;
  }

  ListCourtsData({
    required this.courts,
  });
}

