part of 'ember.dart';

class AdminSummaryVariablesBuilder {
  DateTime from;
  DateTime to;

  final FirebaseDataConnect _dataConnect;
  AdminSummaryVariablesBuilder(this._dataConnect, {required  this.from,required  this.to,});
  Deserializer<AdminSummaryData> dataDeserializer = (dynamic json)  => AdminSummaryData.fromJson(jsonDecode(json));
  Serializer<AdminSummaryVariables> varsSerializer = (AdminSummaryVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<AdminSummaryData, AdminSummaryVariables>> execute() {
    return ref().execute();
  }

  QueryRef<AdminSummaryData, AdminSummaryVariables> ref() {
    AdminSummaryVariables vars= AdminSummaryVariables(from: from,to: to,);
    return _dataConnect.query("AdminSummary", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminSummaryBookings {
  final DateTime date;
  final int startHour;
  final int hours;
  final int total;
  final int amountPaid;
  final String source;
  final String? guestName;
  final AdminSummaryBookingsCourt court;
  final AdminSummaryBookingsUser? user;
  AdminSummaryBookings.fromJson(dynamic json):
  
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  total = nativeFromJson<int>(json['total']),
  amountPaid = nativeFromJson<int>(json['amountPaid']),
  source = nativeFromJson<String>(json['source']),
  guestName = json['guestName'] == null ? null : nativeFromJson<String>(json['guestName']),
  court = AdminSummaryBookingsCourt.fromJson(json['court']),
  user = json['user'] == null ? null : AdminSummaryBookingsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryBookings otherTyped = other as AdminSummaryBookings;
    return date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    total == otherTyped.total && 
    amountPaid == otherTyped.amountPaid && 
    source == otherTyped.source && 
    guestName == otherTyped.guestName && 
    court == otherTyped.court && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([date.hashCode, startHour.hashCode, hours.hashCode, total.hashCode, amountPaid.hashCode, source.hashCode, guestName.hashCode, court.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['total'] = nativeToJson<int>(total);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    json['source'] = nativeToJson<String>(source);
    if (guestName != null) {
      json['guestName'] = nativeToJson<String?>(guestName);
    }
    json['court'] = court.toJson();
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  AdminSummaryBookings({
    required this.date,
    required this.startHour,
    required this.hours,
    required this.total,
    required this.amountPaid,
    required this.source,
    this.guestName,
    required this.court,
    this.user,
  });
}

@immutable
class AdminSummaryBookingsCourt {
  final String id;
  AdminSummaryBookingsCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryBookingsCourt otherTyped = other as AdminSummaryBookingsCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSummaryBookingsCourt({
    required this.id,
  });
}

@immutable
class AdminSummaryBookingsUser {
  final String id;
  final String name;
  AdminSummaryBookingsUser.fromJson(dynamic json):
  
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

    final AdminSummaryBookingsUser otherTyped = other as AdminSummaryBookingsUser;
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

  AdminSummaryBookingsUser({
    required this.id,
    required this.name,
  });
}

@immutable
class AdminSummaryOpenPlayJoins {
  final int heads;
  final int amount;
  final AdminSummaryOpenPlayJoinsOpenPlay openPlay;
  AdminSummaryOpenPlayJoins.fromJson(dynamic json):
  
  heads = nativeFromJson<int>(json['heads']),
  amount = nativeFromJson<int>(json['amount']),
  openPlay = AdminSummaryOpenPlayJoinsOpenPlay.fromJson(json['openPlay']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryOpenPlayJoins otherTyped = other as AdminSummaryOpenPlayJoins;
    return heads == otherTyped.heads && 
    amount == otherTyped.amount && 
    openPlay == otherTyped.openPlay;
    
  }
  @override
  int get hashCode => Object.hashAll([heads.hashCode, amount.hashCode, openPlay.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['heads'] = nativeToJson<int>(heads);
    json['amount'] = nativeToJson<int>(amount);
    json['openPlay'] = openPlay.toJson();
    return json;
  }

  AdminSummaryOpenPlayJoins({
    required this.heads,
    required this.amount,
    required this.openPlay,
  });
}

@immutable
class AdminSummaryOpenPlayJoinsOpenPlay {
  final DateTime date;
  final AdminSummaryOpenPlayJoinsOpenPlayCourt court;
  AdminSummaryOpenPlayJoinsOpenPlay.fromJson(dynamic json):
  
  date = nativeFromJson<DateTime>(json['date']),
  court = AdminSummaryOpenPlayJoinsOpenPlayCourt.fromJson(json['court']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryOpenPlayJoinsOpenPlay otherTyped = other as AdminSummaryOpenPlayJoinsOpenPlay;
    return date == otherTyped.date && 
    court == otherTyped.court;
    
  }
  @override
  int get hashCode => Object.hashAll([date.hashCode, court.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['date'] = nativeToJson<DateTime>(date);
    json['court'] = court.toJson();
    return json;
  }

  AdminSummaryOpenPlayJoinsOpenPlay({
    required this.date,
    required this.court,
  });
}

@immutable
class AdminSummaryOpenPlayJoinsOpenPlayCourt {
  final String id;
  AdminSummaryOpenPlayJoinsOpenPlayCourt.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryOpenPlayJoinsOpenPlayCourt otherTyped = other as AdminSummaryOpenPlayJoinsOpenPlayCourt;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminSummaryOpenPlayJoinsOpenPlayCourt({
    required this.id,
  });
}

@immutable
class AdminSummaryData {
  final List<AdminSummaryBookings> bookings;
  final List<AdminSummaryOpenPlayJoins> openPlayJoins;
  AdminSummaryData.fromJson(dynamic json):
  
  bookings = (json['bookings'] as List<dynamic>)
        .map((e) => AdminSummaryBookings.fromJson(e))
        .toList(),
  openPlayJoins = (json['openPlayJoins'] as List<dynamic>)
        .map((e) => AdminSummaryOpenPlayJoins.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryData otherTyped = other as AdminSummaryData;
    return bookings == otherTyped.bookings && 
    openPlayJoins == otherTyped.openPlayJoins;
    
  }
  @override
  int get hashCode => Object.hashAll([bookings.hashCode, openPlayJoins.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookings'] = bookings.map((e) => e.toJson()).toList();
    json['openPlayJoins'] = openPlayJoins.map((e) => e.toJson()).toList();
    return json;
  }

  AdminSummaryData({
    required this.bookings,
    required this.openPlayJoins,
  });
}

@immutable
class AdminSummaryVariables {
  final DateTime from;
  final DateTime to;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminSummaryVariables.fromJson(Map<String, dynamic> json):
  
  from = nativeFromJson<DateTime>(json['from']),
  to = nativeFromJson<DateTime>(json['to']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminSummaryVariables otherTyped = other as AdminSummaryVariables;
    return from == otherTyped.from && 
    to == otherTyped.to;
    
  }
  @override
  int get hashCode => Object.hashAll([from.hashCode, to.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['from'] = nativeToJson<DateTime>(from);
    json['to'] = nativeToJson<DateTime>(to);
    return json;
  }

  AdminSummaryVariables({
    required this.from,
    required this.to,
  });
}

