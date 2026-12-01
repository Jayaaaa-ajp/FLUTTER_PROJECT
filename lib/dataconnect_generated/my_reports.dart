part of 'ember.dart';

class MyReportsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyReportsVariablesBuilder(this._dataConnect, );
  Deserializer<MyReportsData> dataDeserializer = (dynamic json)  => MyReportsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyReportsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyReportsData, void> ref() {
    
    return _dataConnect.query("MyReports", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyReportsReports {
  final String id;
  final String category;
  final String message;
  final String status;
  final Timestamp createdAt;
  final MyReportsReportsBooking? booking;
  MyReportsReports.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  category = nativeFromJson<String>(json['category']),
  message = nativeFromJson<String>(json['message']),
  status = nativeFromJson<String>(json['status']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  booking = json['booking'] == null ? null : MyReportsReportsBooking.fromJson(json['booking']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyReportsReports otherTyped = other as MyReportsReports;
    return id == otherTyped.id && 
    category == otherTyped.category && 
    message == otherTyped.message && 
    status == otherTyped.status && 
    createdAt == otherTyped.createdAt && 
    booking == otherTyped.booking;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, category.hashCode, message.hashCode, status.hashCode, createdAt.hashCode, booking.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['category'] = nativeToJson<String>(category);
    json['message'] = nativeToJson<String>(message);
    json['status'] = nativeToJson<String>(status);
    json['createdAt'] = createdAt.toJson();
    if (booking != null) {
      json['booking'] = booking!.toJson();
    }
    return json;
  }

  MyReportsReports({
    required this.id,
    required this.category,
    required this.message,
    required this.status,
    required this.createdAt,
    this.booking,
  });
}

@immutable
class MyReportsReportsBooking {
  final String code;
  MyReportsReportsBooking.fromJson(dynamic json):
  
  code = nativeFromJson<String>(json['code']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyReportsReportsBooking otherTyped = other as MyReportsReportsBooking;
    return code == otherTyped.code;
    
  }
  @override
  int get hashCode => code.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    return json;
  }

  MyReportsReportsBooking({
    required this.code,
  });
}

@immutable
class MyReportsData {
  final List<MyReportsReports> reports;
  MyReportsData.fromJson(dynamic json):
  
  reports = (json['reports'] as List<dynamic>)
        .map((e) => MyReportsReports.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyReportsData otherTyped = other as MyReportsData;
    return reports == otherTyped.reports;
    
  }
  @override
  int get hashCode => reports.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['reports'] = reports.map((e) => e.toJson()).toList();
    return json;
  }

  MyReportsData({
    required this.reports,
  });
}

