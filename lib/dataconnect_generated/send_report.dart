part of 'ember.dart';

class SendReportVariablesBuilder {
  String category;
  String message;
  Optional<String> _bookingId = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _photo = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  SendReportVariablesBuilder bookingId(String? t) {
   _bookingId.value = t;
   return this;
  }
  SendReportVariablesBuilder photo(String? t) {
   _photo.value = t;
   return this;
  }

  SendReportVariablesBuilder(this._dataConnect, {required  this.category,required  this.message,});
  Deserializer<SendReportData> dataDeserializer = (dynamic json)  => SendReportData.fromJson(jsonDecode(json));
  Serializer<SendReportVariables> varsSerializer = (SendReportVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SendReportData, SendReportVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SendReportData, SendReportVariables> ref() {
    SendReportVariables vars= SendReportVariables(category: category,message: message,bookingId: _bookingId,photo: _photo,);
    return _dataConnect.mutation("SendReport", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SendReportReportInsert {
  final String id;
  SendReportReportInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendReportReportInsert otherTyped = other as SendReportReportInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendReportReportInsert({
    required this.id,
  });
}

@immutable
class SendReportData {
  final SendReportReportInsert report_insert;
  SendReportData.fromJson(dynamic json):
  
  report_insert = SendReportReportInsert.fromJson(json['report_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendReportData otherTyped = other as SendReportData;
    return report_insert == otherTyped.report_insert;
    
  }
  @override
  int get hashCode => report_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['report_insert'] = report_insert.toJson();
    return json;
  }

  SendReportData({
    required this.report_insert,
  });
}

@immutable
class SendReportVariables {
  final String category;
  final String message;
  late final Optional<String>bookingId;
  late final Optional<String>photo;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SendReportVariables.fromJson(Map<String, dynamic> json):
  
  category = nativeFromJson<String>(json['category']),
  message = nativeFromJson<String>(json['message']) {
  
  
  
  
    bookingId = Optional.optional(nativeFromJson, nativeToJson);
    bookingId.value = json['bookingId'] == null ? null : nativeFromJson<String>(json['bookingId']);
  
  
    photo = Optional.optional(nativeFromJson, nativeToJson);
    photo.value = json['photo'] == null ? null : nativeFromJson<String>(json['photo']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendReportVariables otherTyped = other as SendReportVariables;
    return category == otherTyped.category && 
    message == otherTyped.message && 
    bookingId == otherTyped.bookingId && 
    photo == otherTyped.photo;
    
  }
  @override
  int get hashCode => Object.hashAll([category.hashCode, message.hashCode, bookingId.hashCode, photo.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['category'] = nativeToJson<String>(category);
    json['message'] = nativeToJson<String>(message);
    if(bookingId.state == OptionalState.set) {
      json['bookingId'] = bookingId.toJson();
    }
    if(photo.state == OptionalState.set) {
      json['photo'] = photo.toJson();
    }
    return json;
  }

  SendReportVariables({
    required this.category,
    required this.message,
    required this.bookingId,
    required this.photo,
  });
}

