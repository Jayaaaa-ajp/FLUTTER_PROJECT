part of 'ember.dart';

class LatestAnnouncementVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  LatestAnnouncementVariablesBuilder(this._dataConnect, );
  Deserializer<LatestAnnouncementData> dataDeserializer = (dynamic json)  => LatestAnnouncementData.fromJson(jsonDecode(json));
  
  Future<QueryResult<LatestAnnouncementData, void>> execute() {
    return ref().execute();
  }

  QueryRef<LatestAnnouncementData, void> ref() {
    
    return _dataConnect.query("LatestAnnouncement", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class LatestAnnouncementAnnouncements {
  final String id;
  final String title;
  final String message;
  final Timestamp createdAt;
  LatestAnnouncementAnnouncements.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  title = nativeFromJson<String>(json['title']),
  message = nativeFromJson<String>(json['message']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final LatestAnnouncementAnnouncements otherTyped = other as LatestAnnouncementAnnouncements;
    return id == otherTyped.id && 
    title == otherTyped.title && 
    message == otherTyped.message && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, title.hashCode, message.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['title'] = nativeToJson<String>(title);
    json['message'] = nativeToJson<String>(message);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  LatestAnnouncementAnnouncements({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
  });
}

@immutable
class LatestAnnouncementData {
  final List<LatestAnnouncementAnnouncements> announcements;
  LatestAnnouncementData.fromJson(dynamic json):
  
  announcements = (json['announcements'] as List<dynamic>)
        .map((e) => LatestAnnouncementAnnouncements.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final LatestAnnouncementData otherTyped = other as LatestAnnouncementData;
    return announcements == otherTyped.announcements;
    
  }
  @override
  int get hashCode => announcements.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['announcements'] = announcements.map((e) => e.toJson()).toList();
    return json;
  }

  LatestAnnouncementData({
    required this.announcements,
  });
}

