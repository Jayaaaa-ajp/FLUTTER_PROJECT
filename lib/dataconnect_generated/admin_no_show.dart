part of 'ember.dart';

class AdminNoShowVariablesBuilder {
  String id;
  String userId;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  AdminNoShowVariablesBuilder(this._dataConnect, {required  this.id,required  this.userId,required  this.title,required  this.body,});
  Deserializer<AdminNoShowData> dataDeserializer = (dynamic json)  => AdminNoShowData.fromJson(jsonDecode(json));
  Serializer<AdminNoShowVariables> varsSerializer = (AdminNoShowVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminNoShowData, AdminNoShowVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminNoShowData, AdminNoShowVariables> ref() {
    AdminNoShowVariables vars= AdminNoShowVariables(id: id,userId: userId,title: title,body: body,);
    return _dataConnect.mutation("AdminNoShow", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminNoShowBookingUpdate {
  final String id;
  AdminNoShowBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminNoShowBookingUpdate otherTyped = other as AdminNoShowBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminNoShowBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminNoShowNotificationInsert {
  final String id;
  AdminNoShowNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminNoShowNotificationInsert otherTyped = other as AdminNoShowNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminNoShowNotificationInsert({
    required this.id,
  });
}

@immutable
class AdminNoShowData {
  final AdminNoShowBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final AdminNoShowNotificationInsert notification_insert;
  AdminNoShowData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminNoShowBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  notification_insert = AdminNoShowNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminNoShowData otherTyped = other as AdminNoShowData;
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

  AdminNoShowData({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.notification_insert,
  });
}

@immutable
class AdminNoShowVariables {
  final String id;
  final String userId;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminNoShowVariables.fromJson(Map<String, dynamic> json):
  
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

    final AdminNoShowVariables otherTyped = other as AdminNoShowVariables;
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

  AdminNoShowVariables({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });
}

