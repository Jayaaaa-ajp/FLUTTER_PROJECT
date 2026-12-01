part of 'ember.dart';

class AdminCancelUnpaidVariablesBuilder {
  String id;
  String userId;
  String reason;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminCancelUnpaidVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.reason,required  this.title,required  this.body,});
  Deserializer<AdminCancelUnpaidData> dataDeserializer = (dynamic json)  => AdminCancelUnpaidData.fromJson(jsonDecode(json));
  Serializer<AdminCancelUnpaidVariables> varsSerializer = (AdminCancelUnpaidVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCancelUnpaidData, AdminCancelUnpaidVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCancelUnpaidData, AdminCancelUnpaidVariables> ref() {
    AdminCancelUnpaidVariables vars= AdminCancelUnpaidVariables(id: id,userId: userId,reason: reason,title: title,body: body,);
    return _dataConnect.mutation("AdminCancelUnpaid", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCancelUnpaidBookingUpdate {
  final String id;
  AdminCancelUnpaidBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelUnpaidBookingUpdate otherTyped = other as AdminCancelUnpaidBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelUnpaidBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminCancelUnpaidNotificationInsert {
  final String id;
  AdminCancelUnpaidNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelUnpaidNotificationInsert otherTyped = other as AdminCancelUnpaidNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelUnpaidNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminCancelUnpaidData {
  final AdminCancelUnpaidBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final AdminCancelUnpaidNotificationInsert notification_insert;
  AdminCancelUnpaidData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminCancelUnpaidBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  notification_insert = AdminCancelUnpaidNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelUnpaidData otherTyped = other as AdminCancelUnpaidData;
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

  AdminCancelUnpaidData({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.notification_insert,
  });
}

@immutable
class AdminCancelUnpaidVariables {
  final String id;
  final String userId;
  final String reason;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCancelUnpaidVariables.fromJson(Map<String, dynamic> json):
  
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

    final AdminCancelUnpaidVariables otherTyped = other as AdminCancelUnpaidVariables;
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

  AdminCancelUnpaidVariables({
    required this.id,
    required this.userId,
    required this.reason,
    required this.title,
    required this.body,
  });
}

