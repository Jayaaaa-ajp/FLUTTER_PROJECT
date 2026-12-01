part of 'ember.dart';

class AdminApprovePaymentVariablesBuilder {
  String id;
  String userId;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminApprovePaymentVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.title,required  this.body,});
  Deserializer<AdminApprovePaymentData> dataDeserializer = (dynamic json)  => AdminApprovePaymentData.fromJson(jsonDecode(json));
  Serializer<AdminApprovePaymentVariables> varsSerializer = (AdminApprovePaymentVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminApprovePaymentData, AdminApprovePaymentVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminApprovePaymentData, AdminApprovePaymentVariables> ref() {
    AdminApprovePaymentVariables vars= AdminApprovePaymentVariables(id: id,userId: userId,title: title,body: body,);
    return _dataConnect.mutation("AdminApprovePayment", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminApprovePaymentBookingUpdate {
  final String id;
  AdminApprovePaymentBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminApprovePaymentBookingUpdate otherTyped = other as AdminApprovePaymentBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminApprovePaymentBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminApprovePaymentNotificationInsert {
  final String id;
  AdminApprovePaymentNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminApprovePaymentNotificationInsert otherTyped = other as AdminApprovePaymentNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminApprovePaymentNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminApprovePaymentData {
  final AdminApprovePaymentBookingUpdate? booking_update;
  final AdminApprovePaymentNotificationInsert notification_insert;
  AdminApprovePaymentData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminApprovePaymentBookingUpdate.fromJson(json['booking_update']),
  notification_insert = AdminApprovePaymentNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminApprovePaymentData otherTyped = other as AdminApprovePaymentData;
    return booking_update == otherTyped.booking_update && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  AdminApprovePaymentData({
    this.booking_update,
    required this.notification_insert,
  });
}

@immutable
class AdminApprovePaymentVariables {
  final String id;
  final String userId;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminApprovePaymentVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  userId = nativeFromJson<String>(json['userId']),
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

    final AdminApprovePaymentVariables otherTyped = other as AdminApprovePaymentVariables;
    return id == otherTyped.id && 
    userId == otherTyped.userId && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, userId.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['userId'] = nativeToJson<String>(userId);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  AdminApprovePaymentVariables({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });
}

