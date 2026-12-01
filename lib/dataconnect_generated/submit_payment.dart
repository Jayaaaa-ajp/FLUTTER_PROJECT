part of 'ember.dart';

class SubmitPaymentVariablesBuilder {
  String id;
  String payMethod;
  String payOption;
  int amountPaid;
  String image;
  String title;
  String body;

  final FirebaseDataConnect _dataConnect;
  SubmitPaymentVariablesBuilder(this._dataConnect, {required  this.id,required  this.payMethod,required  this.payOption,required  this.amountPaid,required  this.image,required  this.title,required  this.body,});
  Deserializer<SubmitPaymentData> dataDeserializer = (dynamic json)  => SubmitPaymentData.fromJson(jsonDecode(json));
  Serializer<SubmitPaymentVariables> varsSerializer = (SubmitPaymentVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SubmitPaymentData, SubmitPaymentVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SubmitPaymentData, SubmitPaymentVariables> ref() {
    SubmitPaymentVariables vars= SubmitPaymentVariables(id: id,payMethod: payMethod,payOption: payOption,amountPaid: amountPaid,image: image,title: title,body: body,);
    return _dataConnect.mutation("SubmitPayment", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SubmitPaymentBookingUpdate {
  final String id;
  SubmitPaymentBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SubmitPaymentBookingUpdate otherTyped = other as SubmitPaymentBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SubmitPaymentBookingUpdate({
    required this.id,
  });
}

@immutable
class SubmitPaymentReceiptInsert {
  final String id;
  SubmitPaymentReceiptInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SubmitPaymentReceiptInsert otherTyped = other as SubmitPaymentReceiptInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SubmitPaymentReceiptInsert({
    required this.id,
  });
}

@immutable
class SubmitPaymentNotificationInsert {
  final String id;
  SubmitPaymentNotificationInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SubmitPaymentNotificationInsert otherTyped = other as SubmitPaymentNotificationInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SubmitPaymentNotificationInsert({
    required this.id,
  });
}

@immutable
class SubmitPaymentData {
  final SubmitPaymentBookingUpdate? booking_update;
  final SubmitPaymentReceiptInsert receipt_insert;
  final SubmitPaymentNotificationInsert notification_insert;
  SubmitPaymentData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : SubmitPaymentBookingUpdate.fromJson(json['booking_update']),
  receipt_insert = SubmitPaymentReceiptInsert.fromJson(json['receipt_insert']),
  notification_insert = SubmitPaymentNotificationInsert.fromJson(json['notification_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SubmitPaymentData otherTyped = other as SubmitPaymentData;
    return booking_update == otherTyped.booking_update && 
    receipt_insert == otherTyped.receipt_insert && 
    notification_insert == otherTyped.notification_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, receipt_insert.hashCode, notification_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['receipt_insert'] = receipt_insert.toJson();
    json['notification_insert'] = notification_insert.toJson();
    return json;
  }

  SubmitPaymentData({
    this.booking_update,
    required this.receipt_insert,
    required this.notification_insert,
  });
}

@immutable
class SubmitPaymentVariables {
  final String id;
  final String payMethod;
  final String payOption;
  final int amountPaid;
  final String image;
  final String title;
  final String body;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SubmitPaymentVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  payMethod = nativeFromJson<String>(json['payMethod']),
  payOption = nativeFromJson<String>(json['payOption']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  image = nativeFromJson<String>(json['image']),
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

    final SubmitPaymentVariables otherTyped = other as SubmitPaymentVariables;
    return id == otherTyped.id && 
    payMethod == otherTyped.payMethod && 
    payOption == otherTyped.payOption && 
    amountPaid == otherTyped.amountPaid && 
    image == otherTyped.image && 
    title == otherTyped.title && 
    body == otherTyped.body;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, payMethod.hashCode, payOption.hashCode, amountPaid.hashCode, image.hashCode, title.hashCode, body.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['payMethod'] = nativeToJson<String>(payMethod);
    json['payOption'] = nativeToJson<String>(payOption);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['image'] = nativeToJson<String>(image);
    json['title'] = nativeToJson<String>(title);
    json['body'] = nativeToJson<String>(body);
    return json;
  }

  SubmitPaymentVariables({
    required this.id,
    required this.payMethod,
    required this.payOption,
    required this.amountPaid,
    required this.image,
    required this.title,
    required this.body,
  });
}

