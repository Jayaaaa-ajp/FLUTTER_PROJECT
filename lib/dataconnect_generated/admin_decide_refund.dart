part of 'ember.dart';

class AdminDecideRefundVariablesBuilder {
  String id;
  String bookingId;
  String userId;
  String status;
  String bookingStatus;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminDecideRefundVariablesBuilder(this._dataConnect, {required  this.id,required  this.bookingId,required  this.userId,required  this.status,required  this.bookingStatus,required  this.title,required  this.body,});
  Deserializer<AdminDecideRefundData> dataDeserializer = (dynamic json)  => AdminDecideRefundData.fromJson(jsonDecode(json));
  Serializer<AdminDecideRefundVariables> varsSerializer = (AdminDecideRefundVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminDecideRefundData, AdminDecideRefundVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminDecideRefundData, AdminDecideRefundVariables> ref() {
    AdminDecideRefundVariables vars= AdminDecideRefundVariables(id: id,bookingId: bookingId,userId: userId,status: status,bookingStatus: bookingStatus,title: title,body: body,);
    return _dataConnect.mutation("AdminDecideRefund", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminDecideRefundRefundUpdate {
  final String id;
  AdminDecideRefundRefundUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDecideRefundRefundUpdate otherTyped = other as AdminDecideRefundRefundUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDecideRefundRefundUpdate({
    required this.id,
  });
}

@immutable
class AdminDecideRefundBookingUpdate {
  final String id;
  AdminDecideRefundBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDecideRefundBookingUpdate otherTyped = other as AdminDecideRefundBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDecideRefundBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminDecideRefundNotificationInsert {
  final String id;
  AdminDecideRefundNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDecideRefundNotificationInsert otherTyped = other as AdminDecideRefundNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminDecideRefundNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminDecideRefundData {
  final AdminDecideRefundRefundUpdate? refund_update;
  final AdminDecideRefundBookingUpdate? booking_update;
  final AdminDecideRefundNotificationInsert notification_insert;
  AdminDecideRefundData.fromJson(dynamic json):
  
  refund_update = json['refund_update'] == null ? null : AdminDecideRefundRefundUpdate.fromJson(json['refund_update']),
  booking_update = json['booking_update'] == null ? null : AdminDecideRefundBookingUpdate.fromJson(json['booking_update']),
  notification_insert = AdminDecideRefundNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminDecideRefundData otherTyped = other as AdminDecideRefundData;
    return refund_update == otherTyped.refund_update && 
    booking_update == otherTyped.booking_update && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([refund_update.hashCode, booking_update.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (refund_update != null) {
      json['refund_update'] = refund_update!.toJson();
    }
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  AdminDecideRefundData({
    this.refund_update,
    this.booking_update,
    required this.notification_insert,
  });
}

@immutable
class AdminDecideRefundVariables {
  final String id;
  final String bookingId;
  final String userId;
  final String status;
  final String bookingStatus;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminDecideRefundVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  bookingId = nativeFromJson<String>(json['bookingId']),
  userId = nativeFromJson<String>(json['userId']),
  status = nativeFromJson<String>(json['status']),
  bookingStatus = nativeFromJson<String>(json['bookingStatus']),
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

    final AdminDecideRefundVariables otherTyped = other as AdminDecideRefundVariables;
    return id == otherTyped.id && 
    bookingId == otherTyped.bookingId && 
    userId == otherTyped.userId && 
    status == otherTyped.status && 
    bookingStatus == otherTyped.bookingStatus && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, bookingId.hashCode, userId.hashCode, status.hashCode, bookingStatus.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['bookingId'] = nativeToJson<String>(bookingId);
    json['userId'] = nativeToJson<String>(userId);
    json['status'] = nativeToJson<String>(status);
    json['bookingStatus'] = nativeToJson<String>(bookingStatus);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  AdminDecideRefundVariables({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.status,
    required this.bookingStatus,
    required this.title,
    required this.body,
  });
}

