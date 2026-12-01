part of 'ember.dart';

class AdminPlayersVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AdminPlayersVariablesBuilder(this._dataConnect, );
  Deserializer<AdminPlayersData> dataDeserializer = (dynamic json)  => AdminPlayersData.fromJson(jsonDecode(json));
  
  Future<QueryResult<AdminPlayersData, void>> execute() {
    return ref().execute();
  }

  QueryRef<AdminPlayersData, void> ref() {
    
    return _dataConnect.query("AdminPlayers", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AdminPlayersUsers {
  final String id;
  AdminPlayersUsers.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminPlayersUsers otherTyped = other as AdminPlayersUsers;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminPlayersUsers({
    required this.id,
  });
}

@immutable
class AdminPlayersData {
  final List<AdminPlayersUsers> users;
  AdminPlayersData.fromJson(dynamic json):
  
  users = (json['users'] as List<dynamic>)
        .map((e) => AdminPlayersUsers.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminPlayersData otherTyped = other as AdminPlayersData;
    return users == otherTyped.users;
    
  }
  @override
  int get hashCode => users.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  AdminPlayersData({
    required this.users,
  });
}

