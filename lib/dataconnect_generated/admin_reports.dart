part of 'ember.dart';

class AdminReportsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  AdminReportsVariablesBuilder(this._dataConnect, );
  Deserializer<AdminReportsData> dataDeserializer = (dynamic json)  => AdminReportsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<AdminReportsData, void>> execute() {
    return ref().execute();
  }

  QueryRef<AdminReportsData, void> ref() {
    
    return _dataConnect.query("AdminReports", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class AdminReportsReports {
  final String id;
  final String category;
  final String message;
  final String status;
  final Timestamp createdAt;
  final AdminReportsReportsUser user;
  final AdminReportsReportsBooking? booking;
  AdminReportsReports.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  category = nativeFromJson<String>(json['category']),
  message = nativeFromJson<String>(json['message']),
  status = nativeFromJson<String>(json['status']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  user = AdminReportsReportsUser.fromJson(json['user']),
  booking = json['booking'] == null ? null : AdminReportsReportsBooking.fromJson(json['booking']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportsReports otherTyped = other as AdminReportsReports;
    return id == otherTyped.id && 
    category == otherTyped.category && 
    message == otherTyped.message && 
    status == otherTyped.status && 
    createdAt == otherTyped.createdAt && 
    user == otherTyped.user && 
    booking == otherTyped.booking;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, category.hashCode, message.hashCode, status.hashCode, createdAt.hashCode, user.hashCode, booking.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['category'] = nativeToJson<String>(category);
    json['message'] = nativeToJson<String>(message);
    json['status'] = nativeToJson<String>(status);
    json['createdAt'] = createdAt.toJson();
    json['user'] = user.toJson();
    if (booking != null) {
      json['booking'] = booking!.toJson();
    }
    return json;
  }

  AdminReportsReports({
    required this.id,
    required this.category,
    required this.message,
    required this.status,
    required this.createdAt,
    required this.user,
    this.booking,
  });
}

@immutable
class AdminReportsReportsUser {
  final String id;
  final String name;
  AdminReportsReportsUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportsReportsUser otherTyped = other as AdminReportsReportsUser;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  AdminReportsReportsUser({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminReportsReportsBooking {
  final String code;
  final AdminReportsReportsBookingCourt court;
  AdminReportsReportsBooking.fromJson(dynamic json):
  
  code = nativeFromJson<String>(json['code']),
  court = AdminReportsReportsBookingCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportsReportsBooking otherTyped = other as AdminReportsReportsBooking;
    return code == otherTyped.code && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['court'] = court.toJson();
    return json;
  }

  AdminReportsReportsBooking({
    required this.code,
    required this.court,
  });
}

@immutable
class AdminReportsReportsBookingCourt {
  final String id;
  AdminReportsReportsBookingCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportsReportsBookingCourt otherTyped = other as AdminReportsReportsBookingCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminReportsReportsBookingCourt({
    required this.id,
  });
}

@immutable
class AdminReportsData {
  final List<AdminReportsReports> reports;
  AdminReportsData.fromJson(dynamic json):
  
  reports = (json['reports'] as List<dynamic>)
        .map((e) => AdminReportsReports.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminReportsData otherTyped = other as AdminReportsData;
    return reports == otherTyped.reports;
    
  }
  @override
  int get hashCode => reports.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['reports'] = reports.map((e) => e.toJson()).toList();
    return json;
  }

  AdminReportsData({
    required this.reports,
  });
}

