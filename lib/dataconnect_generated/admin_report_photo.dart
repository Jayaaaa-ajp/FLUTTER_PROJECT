part of 'ember.dart';

class AdminReportPhotoVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  AdminReportPhotoVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<AdminReportPhotoData> dataDeserializer = (dynamic json)  => AdminReportPhotoData.fromJson(jsonDecode(json));
  Serializer<AdminReportPhotoVariables> varsSerializer = (AdminReportPhotoVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminReportPhotoData, AdminReportPhotoVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminReportPhotoData, AdminReportPhotoVariables> ref() {
    AdminReportPhotoVariables vars= AdminReportPhotoVariables(id: id,);
    return _dataConnect.query("AdminReportPhoto", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminReportPhotoReport {
  final String? photo;
  AdminReportPhotoReport.fromJson(dynamic json):
  
  photo = json['photo'] == null ? null : nativeFromJson<String>(json['photo']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportPhotoReport otherTyped = other as AdminReportPhotoReport;
    return photo == otherTyped.photo;
    
  }
  @override
  int get hashCode => photo.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (photo != null) {
      json['photo'] = nativeToJson<String?>(photo);
    }
    return json;
  }

  AdminReportPhotoReport({
    this.photo,
  });
}

@immutable
class AdminReportPhotoData {
  final AdminReportPhotoReport? report;
  AdminReportPhotoData.fromJson(dynamic json):
  
  report = json['report'] == null ? null : AdminReportPhotoReport.fromJson(json['report']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportPhotoData otherTyped = other as AdminReportPhotoData;
    return report == otherTyped.report;
    
  }
  @override
  int get hashCode => report.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (report != null) {
      json['report'] = report!.toJson();
    }
    return json;
  }

  AdminReportPhotoData({
    this.report,
  });
}

@immutable
class AdminReportPhotoVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminReportPhotoVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportPhotoVariables otherTyped = other as AdminReportPhotoVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminReportPhotoVariables({
    required this.id,
  });
}

