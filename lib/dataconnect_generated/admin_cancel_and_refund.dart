part of 'ember.dart';

class AdminCancelAndRefundVariablesBuilder {
  String id;
  String userId;
  int amount;
  String reason;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminCancelAndRefundVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.amount,required  this.reason,required  this.title,required  this.body,});
  Deserializer<AdminCancelAndRefundData> dataDeserializer = (dynamic json)  => AdminCancelAndRefundData.fromJson(jsonDecode(json));
  Serializer<AdminCancelAndRefundVariables> varsSerializer = (AdminCancelAndRefundVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCancelAndRefundData, AdminCancelAndRefundVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCancelAndRefundData, AdminCancelAndRefundVariables> ref() {
    AdminCancelAndRefundVariables vars= AdminCancelAndRefundVariables(id: id,userId: userId,amount: amount,reason: reason,title: title,body: body,);
    return _dataConnect.mutation("AdminCancelAndRefund", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCancelAndRefundBookingUpdate {
  final String id;
  AdminCancelAndRefundBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelAndRefundBookingUpdate otherTyped = other as AdminCancelAndRefundBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelAndRefundBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminCancelAndRefundRefundInsert {
  final String id;
  AdminCancelAndRefundRefundInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelAndRefundRefundInsert otherTyped = other as AdminCancelAndRefundRefundInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelAndRefundRefundInsert({
    required this.id,
  });
}

@immutable
class AdminCancelAndRefundNotificationInsert {
  final String id;
  AdminCancelAndRefundNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelAndRefundNotificationInsert otherTyped = other as AdminCancelAndRefundNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminCancelAndRefundNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminCancelAndRefundData {
  final AdminCancelAndRefundBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final AdminCancelAndRefundRefundInsert refund_insert;
  final AdminCancelAndRefundNotificationInsert notification_insert;
  AdminCancelAndRefundData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminCancelAndRefundBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  refund_insert = AdminCancelAndRefundRefundInsert.fromJson(json['refund_insert']),
  notification_insert = AdminCancelAndRefundNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCancelAndRefundData otherTyped = other as AdminCancelAndRefundData;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    refund_insert == otherTyped.refund_insert && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode, refund_insert.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['refund_insert'] = refund_insert.toJson();
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  AdminCancelAndRefundData({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.refund_insert,
    required this.notification_insert,
  });
}

@immutable
class AdminCancelAndRefundVariables {
  final String id;
  final String userId;
  final int amount;
  final String reason;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCancelAndRefundVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  userId = nativeFromJson<String>(json['userId']),
  amount = nativeFromJson<int>(json['amount']),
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

    final AdminCancelAndRefundVariables otherTyped = other as AdminCancelAndRefundVariables;
    return id == otherTyped.id && 
    userId == otherTyped.userId && 
    amount == otherTyped.amount && 
    reason == otherTyped.reason && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, userId.hashCode, amount.hashCode, reason.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['userId'] = nativeToJson<String>(userId);
    json['amount'] = nativeToJson<int>(amount);
    json['reason'] = nativeToJson<String>(reason);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  AdminCancelAndRefundVariables({
    required this.id,
    required this.userId,
    required this.amount,
    required this.reason,
    required this.title,
    required this.body,
  });
}

