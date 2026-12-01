part of 'ember.dart';

class AdminSetReportStatusVariablesBuilder {
  String id;
  String userId;
  String status;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminSetReportStatusVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.status,required  this.title,required  this.body,});
  Deserializer<AdminSetReportStatusData> dataDeserializer = (dynamic json)  => AdminSetReportStatusData.fromJson(jsonDecode(json));
  Serializer<AdminSetReportStatusVariables> varsSerializer = (AdminSetReportStatusVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminSetReportStatusData, AdminSetReportStatusVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminSetReportStatusData, AdminSetReportStatusVariables> ref() {
    AdminSetReportStatusVariables vars= AdminSetReportStatusVariables(id: id,userId: userId,status: status,title: title,body: body,);
    return _dataConnect.mutation("AdminSetReportStatus", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminSetReportStatusReportUpdate {
  final String id;
  AdminSetReportStatusReportUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetReportStatusReportUpdate otherTyped = other as AdminSetReportStatusReportUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSetReportStatusReportUpdate({
    required this.id,
  });
}

@immutable
class AdminSetReportStatusNotificationInsert {
  final String id;
  AdminSetReportStatusNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetReportStatusNotificationInsert otherTyped = other as AdminSetReportStatusNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSetReportStatusNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminSetReportStatusData {
  final AdminSetReportStatusReportUpdate? report_update;
  final AdminSetReportStatusNotificationInsert notification_insert;
  AdminSetReportStatusData.fromJson(dynamic json):
  
  report_update = json['report_update'] == null ? null : AdminSetReportStatusReportUpdate.fromJson(json['report_update']),
  notification_insert = AdminSetReportStatusNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetReportStatusData otherTyped = other as AdminSetReportStatusData;
    return report_update == otherTyped.report_update && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([report_update.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (report_update != null) {
      json['report_update'] = report_update!.toJson();
    }
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  AdminSetReportStatusData({
    this.report_update,
    required this.notification_insert,
  });
}

@immutable
class AdminSetReportStatusVariables {
  final String id;
  final String userId;
  final String status;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminSetReportStatusVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  userId = nativeFromJson<String>(json['userId']),
  status = nativeFromJson<String>(json['status']),
  title = nativeFromJson<String>(json['title']),
  body = nativeFromJson<String>(json['body']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSetReportStatusVariables otherTyped = other as AdminSetReportStatusVariables;
    return id == otherTyped.id && 
    userId == otherTyped.userId && 
    status == otherTyped.status && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, userId.hashCode, status.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['userId'] = nativeToJson<String>(userId);
    json['status'] = nativeToJson<String>(status);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  AdminSetReportStatusVariables({
    required this.id,
    required this.userId,
    required this.status,
    required this.title,
    required this.body,
  });
}

