part of 'ember.dart';

class AdminAnnouncementsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AdminAnnouncementsVariablesBuilder(this._dataConnect, );
  Deserializer<AdminAnnouncementsData> dataDeserializer = (dynamic json)  => AdminAnnouncementsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<AdminAnnouncementsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<AdminAnnouncementsData, void> ref() {
    
    return _dataConnect.query("AdminAnnouncements", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AdminAnnouncementsAnnouncements {
  final String id;
  final String title;
  final String message;
  final String audience;
  final Timestamp createdAt;
  AdminAnnouncementsAnnouncements.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  message = nativeFromJson<String>(json['message']),
  audience = nativeFromJson<String>(json['audience']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnouncementsAnnouncements otherTyped = other as AdminAnnouncementsAnnouncements;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    message == otherTyped.message && 
    audience == otherTyped.audience && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, message.hashCode, audience.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    json['message'] = nativeToJson<String>(message);
    json['audience'] = nativeToJson<String>(audience);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  AdminAnnouncementsAnnouncements({
    required this.id,
    required this.title,
    required this.message,
    required this.audience,
    required this.createdAt,
  });
}

@immutable
class AdminAnnouncementsData {
  final List<AdminAnnouncementsAnnouncements> announcements;
  AdminAnnouncementsData.fromJson(dynamic json):
  
  announcements = (json['announcements'] as List<dynamic>)
        .map((e) => AdminAnnouncementsAnnouncements.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnouncementsData otherTyped = other as AdminAnnouncementsData;
    return announcements == otherTyped.announcements;
    
  }
  @override
  int get hashCode => announcements.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['announcements'] = announcements.map((e) => e.toJson()).toList();
    return json;
  }

  AdminAnnouncementsData({
    required this.announcements,
  });
}

