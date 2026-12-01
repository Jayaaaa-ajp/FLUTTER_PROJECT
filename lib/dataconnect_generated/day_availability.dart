part of 'ember.dart';

class DayAvailabilityVariablesBuilder {
  DateTime date;

  final FirebaseDataConnect _dataConnect;
  DayAvailabilityVariablesBuilder(this._dataConnect, {required  this.date,});
  Deserializer<DayAvailabilityData> dataDeserializer = (dynamic json)  => DayAvailabilityData.fromJson(jsonDecode(json));
  Serializer<DayAvailabilityVariables> varsSerializer = (DayAvailabilityVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<DayAvailabilityData, DayAvailabilityVariables>> execute() {
    return ref().execute();
  }

  QueryRef<DayAvailabilityData, DayAvailabilityVariables> ref() {
    DayAvailabilityVariables vars= DayAvailabilityVariables(date: date,);
    return _dataConnect.query("DayAvailability", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DayAvailabilityBookingHours {
  final int hour;
  final DayAvailabilityBookingHoursCourt court;
  final DayAvailabilityBookingHoursBooking booking;
  DayAvailabilityBookingHours.fromJson(dynamic json):
  
  hour = nativeFromJson<int>(json['hour']),
  court = DayAvailabilityBookingHoursCourt.fromJson(json['court']),
  booking = DayAvailabilityBookingHoursBooking.fromJson(json['booking']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityBookingHours otherTyped = other as DayAvailabilityBookingHours;
    return hour == otherTyped.hour && 
    court == otherTyped.court && 
    booking == otherTyped.booking;
    
  }
  @override
  int get hashCode => Object.hashAll([hour.hashCode, court.hashCode, booking.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['hour'] = nativeToJson<int>(hour);
    json['court'] = court.toJson();
    json['booking'] = booking.toJson();
    return json;
  }

  DayAvailabilityBookingHours({
    required this.hour,
    required this.court,
    required this.booking,
  });
}

@immutable
class DayAvailabilityBookingHoursCourt {
  final String id;
  DayAvailabilityBookingHoursCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityBookingHoursCourt otherTyped = other as DayAvailabilityBookingHoursCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  DayAvailabilityBookingHoursCourt({
    required this.id,
  });
}

@immutable
class DayAvailabilityBookingHoursBooking {
  final String id;
  final String status;
  final Timestamp holdExpiresAt;
  DayAvailabilityBookingHoursBooking.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  status = nativeFromJson<String>(json['status']),
  holdExpiresAt = Timestamp.fromJson(json['holdExpiresAt']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityBookingHoursBooking otherTyped = other as DayAvailabilityBookingHoursBooking;
    return id == otherTyped.id && 
    status == otherTyped.status && 
    holdExpiresAt == otherTyped.holdExpiresAt;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, status.hashCode, holdExpiresAt.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['status'] = nativeToJson<String>(status);
    json['holdExpiresAt'] = holdExpiresAt.toJson();
    return json;
  }

  DayAvailabilityBookingHoursBooking({
    required this.id,
    required this.status,
    required this.holdExpiresAt,
  });
}

@immutable
class DayAvailabilityBlockedHours {
  final int hour;
  final String reason;
  final DayAvailabilityBlockedHoursCourt court;
  DayAvailabilityBlockedHours.fromJson(dynamic json):
  
  hour = nativeFromJson<int>(json['hour']),
  reason = nativeFromJson<String>(json['reason']),
  court = DayAvailabilityBlockedHoursCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityBlockedHours otherTyped = other as DayAvailabilityBlockedHours;
    return hour == otherTyped.hour && 
    reason == otherTyped.reason && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([hour.hashCode, reason.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['hour'] = nativeToJson<int>(hour);
    json['reason'] = nativeToJson<String>(reason);
    json['court'] = court.toJson();
    return json;
  }

  DayAvailabilityBlockedHours({
    required this.hour,
    required this.reason,
    required this.court,
  });
}

@immutable
class DayAvailabilityBlockedHoursCourt {
  final String id;
  DayAvailabilityBlockedHoursCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityBlockedHoursCourt otherTyped = other as DayAvailabilityBlockedHoursCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  DayAvailabilityBlockedHoursCourt({
    required this.id,
  });
}

@immutable
class DayAvailabilityData {
  final List<DayAvailabilityBookingHours> bookingHours;
  final List<DayAvailabilityBlockedHours> blockedHours;
  DayAvailabilityData.fromJson(dynamic json):
  
  bookingHours = (json['bookingHours'] as List<dynamic>)
        .map((e) => DayAvailabilityBookingHours.fromJson(e))
        .toList(),
  blockedHours = (json['blockedHours'] as List<dynamic>)
        .map((e) => DayAvailabilityBlockedHours.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityData otherTyped = other as DayAvailabilityData;
    return bookingHours == otherTyped.bookingHours && 
    blockedHours == otherTyped.blockedHours;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHours.hashCode, blockedHours.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHours'] = bookingHours.map((e) => e.toJson()).toList();
    json['blockedHours'] = blockedHours.map((e) => e.toJson()).toList();
    return json;
  }

  DayAvailabilityData({
    required this.bookingHours,
    required this.blockedHours,
  });
}

@immutable
class DayAvailabilityVariables {
  final DateTime date;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DayAvailabilityVariables.fromJson(Map<String, dynamic> json):
  
  date = nativeFromJson<DateTime>(json['date']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DayAvailabilityVariables otherTyped = other as DayAvailabilityVariables;
    return date == otherTyped.date;
    
  }
  @override
  int get hashCode => date.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    return json;
  }

  DayAvailabilityVariables({
    required this.date,
  });
}

