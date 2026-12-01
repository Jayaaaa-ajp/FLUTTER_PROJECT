part of 'ember.dart';

class MyNotificationsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyNotificationsVariablesBuilder(this._dataConnect, );
  Deserializer<MyNotificationsData> dataDeserializer = (dynamic json)  => MyNotificationsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyNotificationsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyNotificationsData, void> ref() {
    
    return _dataConnect.query("MyNotifications", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyNotificationsNotifications {
  final String id;
  final String kind;
  final String title;
  final String body;
  final bool read;
  final Timestamp createdAt;
  MyNotificationsNotifications.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  kind = nativeFromJson<String>(json['kind']),
  title = nativeFromJson<String>(json['title']),
  body = nativeFromJson<String>(json['body']),
  read = nativeFromJson<bool>(json['read']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyNotificationsNotifications otherTyped = other as MyNotificationsNotifications;
    return id == otherTyped.id && 
    kind == otherTyped.kind && 
    title == otherTyped.title && 
    body == otherTyped.body && 
    read == otherTyped.read && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, kind.hashCode, title.hashCode, body.hashCode, read.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['kind'] = nativeToJson<String>(kind);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    json['read'] = nativeToJson<bool>(read);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  MyNotificationsNotifications({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.read,
    required this.createdAt,
  });
}

@immutable
class MyNotificationsData {
  final List<MyNotificationsNotifications> notifications;
  MyNotificationsData.fromJson(dynamic json):
  
  notifications = (json['notifications'] as List<dynamic>)
        .map((e) => MyNotificationsNotifications.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyNotificationsData otherTyped = other as MyNotificationsData;
    return notifications == otherTyped.notifications;
    
  }
  @override
  int get hashCode => notifications.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['notifications'] = notifications.map((e) => e.toJson()).toList();
    return json;
  }

  MyNotificationsData({
    required this.notifications,
  });
}

