part of 'ember.dart';

class MyDataVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  MyDataVariablesBuilder(this._dataConnect, );
  Deserializer<MyDataData> dataDeserializer = (dynamic json)  => MyDataData.fromJson(jsonDecode(json));
  
  Future<QueryResult<MyDataData, void>> execute() {
    return ref().execute();
  }

  QueryRef<MyDataData, void> ref() {
    
    return _dataConnect.query("MyData", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class MyDataUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final Timestamp createdAt;
  final Timestamp? privacyAcceptedAt;
  MyDataUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  email = nativeFromJson<String>(json['email']),
  phone = json['phone'] == null ? null : nativeFromJson<String>(json['phone']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  privacyAcceptedAt = json['privacyAcceptedAt'] == null ? null : Timestamp.fromJson(json['privacyAcceptedAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataUser otherTyped = other as MyDataUser;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    email == otherTyped.email && 
    phone == otherTyped.phone && 
    createdAt == otherTyped.createdAt && 
    privacyAcceptedAt == otherTyped.privacyAcceptedAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, email.hashCode, phone.hashCode, createdAt.hashCode, privacyAcceptedAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['email'] = nativeToJson<String>(email);
    if (phone != null) {
      json['phone'] = nativeToJson<String?>(phone);
    }
    json['createdAt'] = createdAt.toJson();
    if (privacyAcceptedAt != null) {
      json['privacyAcceptedAt'] = privacyAcceptedAt!.toJson();
    }
    return json;
  }

  MyDataUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.createdAt,
    this.privacyAcceptedAt,
  });
}

@immutable
class MyDataBookings {
  final String code;
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final int amountPaid;
  final String status;
  final String? payMethod;
  final Timestamp? paidAt;
  final MyDataBookingsCourt court;
  MyDataBookings.fromJson(dynamic json):
  
  code = nativeFromJson<String>(json['code']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  status = nativeFromJson<String>(json['status']),
  payMethod = json['payMethod'] == null ? null : nativeFromJson<String>(json['payMethod']),
  paidAt = json['paidAt'] == null ? null : Timestamp.fromJson(json['paidAt']),
  court = MyDataBookingsCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataBookings otherTyped = other as MyDataBookings;
    return code == otherTyped.code && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    status == otherTyped.status && 
    payMethod == otherTyped.payMethod && 
    paidAt == otherTyped.paidAt && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, total.hashCode, amountPaid.hashCode, status.hashCode, payMethod.hashCode, paidAt.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['status'] = nativeToJson<String>(status);
    if (payMethod != null) {
      json['payMethod'] = nativeToJson<String?>(payMethod);
    }
    if (paidAt != null) {
      json['paidAt'] = paidAt!.toJson();
    }
    json['court'] = court.toJson();
    return json;
  }

  MyDataBookings({
    required this.code,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.total,
    required this.amountPaid,
    required this.status,
    this.payMethod,
    this.paidAt,
    required this.court,
  });
}

@immutable
class MyDataBookingsCourt {
  final String name;
  MyDataBookingsCourt.fromJson(dynamic json):
  
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataBookingsCourt otherTyped = other as MyDataBookingsCourt;
    return name == otherTyped.name;
    
  }
  @override
  int get hashCode => name.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  MyDataBookingsCourt({
    required this.name,
  });
}

@immutable
class MyDataReports {
  final String category;
  final String message;
  final String status;
  final Timestamp createdAt;
  MyDataReports.fromJson(dynamic json):
  
  category = nativeFromJson<String>(json['category']),
  message = nativeFromJson<String>(json['message']),
  status = nativeFromJson<String>(json['status']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataReports otherTyped = other as MyDataReports;
    return category == otherTyped.category && 
    message == otherTyped.message && 
    status == otherTyped.status && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([category.hashCode, message.hashCode, status.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['category'] = nativeToJson<String>(category);
    json['message'] = nativeToJson<String>(message);
    json['status'] = nativeToJson<String>(status);
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  MyDataReports({
    required this.category,
    required this.message,
    required this.status,
    required this.createdAt,
  });
}

@immutable
class MyDataFeedbacks {
  final int rating;
  final List<String>? tags;
  final String? message;
  final Timestamp createdAt;
  MyDataFeedbacks.fromJson(dynamic json):
  
  rating = nativeFromJson<int>(json['rating']),
  tags = json['tags'] == null ? null : (json['tags'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
  message = json['message'] == null ? null : nativeFromJson<String>(json['message']),
  createdAt = Timestamp.fromJson(json['createdAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataFeedbacks otherTyped = other as MyDataFeedbacks;
    return rating == otherTyped.rating && 
    tags == otherTyped.tags && 
    message == otherTyped.message && 
    createdAt == otherTyped.createdAt;
    
  }
  @override
  int get hashCode => Object.hashAll([rating.hashCode, tags.hashCode, message.hashCode, createdAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['rating'] = nativeToJson<int>(rating);
    if (tags != null) {
      json['tags'] = tags?.map((e) => nativeToJson<String>(e)).toList();
    }
    if (message != null) {
      json['message'] = nativeToJson<String?>(message);
    }
    json['createdAt'] = createdAt.toJson();
    return json;
  }

  MyDataFeedbacks({
    required this.rating,
    this.tags,
    this.message,
    required this.createdAt,
  });
}

@immutable
class MyDataData {
  final MyDataUser? user;
  final List<MyDataBookings> bookings;
  final List<MyDataReports> reports;
  final List<MyDataFeedbacks> feedbacks;
  MyDataData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : MyDataUser.fromJson(json['user']),
  bookings = (json['bookings'] as List<dynamic>)
        .map((e) => MyDataBookings.fromJson(e))
        .toList(),
  reports = (json['reports'] as List<dynamic>)
        .map((e) => MyDataReports.fromJson(e))
        .toList(),
  feedbacks = (json['feedbacks'] as List<dynamic>)
        .map((e) => MyDataFeedbacks.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final MyDataData otherTyped = other as MyDataData;
    return user == otherTyped.user && 
    bookings == otherTyped.bookings && 
    reports == otherTyped.reports && 
    feedbacks == otherTyped.feedbacks;
    
  }
  @override
  int get hashCode => Object.hashAll([user.hashCode, bookings.hashCode, reports.hashCode, feedbacks.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    json['bookings'] = bookings.map((e) => e.toJson()).toList();
    json['reports'] = reports.map((e) => e.toJson()).toList();
    json['feedbacks'] = feedbacks.map((e) => e.toJson()).toList();
    return json;
  }

  MyDataData({
    this.user,
    required this.bookings,
    required this.reports,
    required this.feedbacks,
  });
}

