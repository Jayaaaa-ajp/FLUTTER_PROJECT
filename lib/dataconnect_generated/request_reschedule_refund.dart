part of 'ember.dart';

class RequestRescheduleRefundVariablesBuilder {
  String bookingId;
  int amount;

  final FirebaseDataConnect _dataConnect;
  RequestRescheduleRefundVariablesBuilder(this._dataConnect, {required  this.bookingId,required  this.amount,});
  Deserializer<RequestRescheduleRefundData> dataDeserializer = (dynamic json)  => RequestRescheduleRefundData.fromJson(jsonDecode(json));
  Serializer<RequestRescheduleRefundVariables> varsSerializer = (RequestRescheduleRefundVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<RequestRescheduleRefundData, RequestRescheduleRefundVariables>> execute() {
    return ref().execute();
  }

  MutationRef<RequestRescheduleRefundData, RequestRescheduleRefundVariables> ref() {
    RequestRescheduleRefundVariables vars= RequestRescheduleRefundVariables(bookingId: bookingId,amount: amount,);
    return _dataConnect.mutation("RequestRescheduleRefund", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class RequestRescheduleRefundRefundInsert {
  final String id;
  RequestRescheduleRefundRefundInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RequestRescheduleRefundRefundInsert otherTyped = other as RequestRescheduleRefundRefundInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  RequestRescheduleRefundRefundInsert({
    required this.id,
  });
}

@immutable
class RequestRescheduleRefundData {
  final RequestRescheduleRefundRefundInsert refund_insert;
  RequestRescheduleRefundData.fromJson(dynamic json):
  
  refund_insert = RequestRescheduleRefundRefundInsert.fromJson(json['refund_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RequestRescheduleRefundData otherTyped = other as RequestRescheduleRefundData;
    return refund_insert == otherTyped.refund_insert;
    
  }
  @override
  int get hashCode => refund_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['refund_insert'] = refund_insert.toJson();
    return json;
  }

  RequestRescheduleRefundData({
    required this.refund_insert,
  });
}

@immutable
class RequestRescheduleRefundVariables {
  final String bookingId;
  final int amount;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  RequestRescheduleRefundVariables.fromJson(Map<String, dynamic> json):
  
  bookingId = nativeFromJson<String>(json['bookingId']),
  amount = nativeFromJson<int>(json['amount']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final RequestRescheduleRefundVariables otherTyped = other as RequestRescheduleRefundVariables;
    return bookingId == otherTyped.bookingId && 
    amount == otherTyped.amount;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingId.hashCode, amount.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingId'] = nativeToJson<String>(bookingId);
    json['amount'] = nativeToJson<int>(amount);
    return json;
  }

  RequestRescheduleRefundVariables({
    required this.bookingId,
    required this.amount,
  });
}

