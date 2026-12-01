part of 'ember.dart';

class AdminReceiptVariablesBuilder {
  String bookingId;

  final FirebaseDataConnect _dataConnect;
  AdminReceiptVariablesBuilder(this._dataConnect, {required  this.bookingId,});
  Deserializer<AdminReceiptData> dataDeserializer = (dynamic json)  => AdminReceiptData.fromJson(jsonDecode(json));
  Serializer<AdminReceiptVariables> varsSerializer = (AdminReceiptVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminReceiptData, AdminReceiptVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminReceiptData, AdminReceiptVariables> ref() {
    AdminReceiptVariables vars= AdminReceiptVariables(bookingId: bookingId,);
    return _dataConnect.query("AdminReceipt", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminReceiptReceipts {
  final String image;
  final Timestamp createdAt;
  AdminReceiptReceipts.fromJson(dynamic json):
  
  image = nativeFromJson<String>(json['image']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReceiptReceipts otherTyped = other as AdminReceiptReceipts;
    return image == otherTyped.image && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([image.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['image'] = nativeToJson<String>(image);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  AdminReceiptReceipts({
    required this.image,
    required this.createdAt,
  });
}

@immutable
class AdminReceiptData {
  final List<AdminReceiptReceipts> receipts;
  AdminReceiptData.fromJson(dynamic json):
  
  receipts = (json['receipts'] as List<dynamic>)
        .map((e) => AdminReceiptReceipts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReceiptData otherTyped = other as AdminReceiptData;
    return receipts == otherTyped.receipts;
    
  }
  @override
  int get hashCode => receipts.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['receipts'] = receipts.map((e) => e.toJson()).toList();
    return json;
  }

  AdminReceiptData({
    required this.receipts,
  });
}

@immutable
class AdminReceiptVariables {
  final String bookingId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminReceiptVariables.fromJson(Map<String, dynamic> json):
  
  bookingId = nativeFromJson<String>(json['bookingId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReceiptVariables otherTyped = other as AdminReceiptVariables;
    return bookingId == otherTyped.bookingId;
    
  }
  @override
  int get hashCode => bookingId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingId'] = nativeToJson<String>(bookingId);
    return json;
  }

  AdminReceiptVariables({
    required this.bookingId,
  });
}

