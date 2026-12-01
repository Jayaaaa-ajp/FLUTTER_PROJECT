part of 'ember.dart';

class CancelBookingVariablesBuilder {
  String id;
  String reason;
  int refundAmount;
  String refundStatus;

  final FirebaseDataConnect _dataConnect;
  CancelBookingVariablesBuilder(this._dataConnect, {required  this.id,required  this.reason,required  this.refundAmount,required  this.refundStatus,});
  Deserializer<CancelBookingData> dataDeserializer = (dynamic json)  => CancelBookingData.fromJson(jsonDecode(json));
  Serializer<CancelBookingVariables> varsSerializer = (CancelBookingVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CancelBookingData, CancelBookingVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CancelBookingData, CancelBookingVariables> ref() {
    CancelBookingVariables vars= CancelBookingVariables(id: id,reason: reason,refundAmount: refundAmount,refundStatus: refundStatus,);
    return _dataConnect.mutation("CancelBooking", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CancelBookingBookingUpdate {
  final String id;
  CancelBookingBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelBookingBookingUpdate otherTyped = other as CancelBookingBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CancelBookingBookingUpdate({
    required this.id,
  });
}

@immutable
class CancelBookingRefundInsert {
  final String id;
  CancelBookingRefundInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelBookingRefundInsert otherTyped = other as CancelBookingRefundInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CancelBookingRefundInsert({
    required this.id,
  });
}

@immutable
class CancelBookingData {
  final CancelBookingBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  final CancelBookingRefundInsert refund_insert;
  CancelBookingData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : CancelBookingBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  refund_insert = CancelBookingRefundInsert.fromJson(json['refund_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelBookingData otherTyped = other as CancelBookingData;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    refund_insert == otherTyped.refund_insert;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode, refund_insert.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['refund_insert'] = refund_insert.toJson();
    return json;
  }

  CancelBookingData({
    this.booking_update,
    required this.bookingHour_deleteMany,
    required this.refund_insert,
  });
}

@immutable
class CancelBookingVariables {
  final String id;
  final String reason;
  final int refundAmount;
  final String refundStatus;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CancelBookingVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  reason = nativeFromJson<String>(json['reason']),
  refundAmount = nativeFromJson<int>(json['refundAmount']),
  refundStatus = nativeFromJson<String>(json['refundStatus']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CancelBookingVariables otherTyped = other as CancelBookingVariables;
    return id == otherTyped.id && 
    reason == otherTyped.reason && 
    refundAmount == otherTyped.refundAmount && 
    refundStatus == otherTyped.refundStatus;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, reason.hashCode, refundAmount.hashCode, refundStatus.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['reason'] = nativeToJson<String>(reason);
    json['refundAmount'] = nativeToJson<int>(refundAmount);
    json['refundStatus'] = nativeToJson<String>(refundStatus);
    return json;
  }

  CancelBookingVariables({
    required this.id,
    required this.reason,
    required this.refundAmount,
    required this.refundStatus,
  });
}

