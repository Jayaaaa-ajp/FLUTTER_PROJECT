part of 'ember.dart';

class AdminRejectPaymentVariablesBuilder {
  String id;
  String userId;
  String reason;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminRejectPaymentVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.reason,required  this.title,required  this.body,});
  Deserializer<AdminRejectPaymentData> dataDeserializer = (dynamic json)  => AdminRejectPaymentData.fromJson(jsonDecode(json));
  Serializer<AdminRejectPaymentVariables> varsSerializer = (AdminRejectPaymentVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminRejectPaymentData, AdminRejectPaymentVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminRejectPaymentData, AdminRejectPaymentVariables> ref() {
    AdminRejectPaymentVariables vars= AdminRejectPaymentVariables(id: id,userId: userId,reason: reason,title: title,body: body,);
    return _dataConnect.mutation("AdminRejectPayment", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminRejectPaymentBookingUpdate {
  final String id;
  AdminRejectPaymentBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRejectPaymentBookingUpdate otherTyped = other as AdminRejectPaymentBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminRejectPaymentBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminRejectPaymentNotificationInsert {
  final String id;
  AdminRejectPaymentNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRejectPaymentNotificationInsert otherTyped = other as AdminRejectPaymentNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminRejectPaymentNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminRejectPaymentData {
  final AdminRejectPaymentBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final AdminRejectPaymentNotificationInsert notification_insert;
  AdminRejectPaymentData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminRejectPaymentBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  notification_insert = AdminRejectPaymentNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminRejectPaymentData otherTyped = other as AdminRejectPaymentData;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  AdminRejectPaymentData({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.notification_insert,
  });
}

@immutable
class AdminRejectPaymentVariables {
  final String id;
  final String userId;
  final String reason;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminRejectPaymentVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  userId = nativeFromJson<String>(json['userId']),
  reason = nativeFromJson<String>(json['reason']),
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

    final AdminRejectPaymentVariables otherTyped = other as AdminRejectPaymentVariables;
    return id == otherTyped.id && 
    userId == otherTyped.userId && 
    reason == otherTyped.reason && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, userId.hashCode, reason.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['userId'] = nativeToJson<String>(userId);
    json['reason'] = nativeToJson<String>(reason);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  AdminRejectPaymentVariables({
    required this.id,
    required this.userId,
    required this.reason,
    required this.title,
    required this.body,
  });
}

