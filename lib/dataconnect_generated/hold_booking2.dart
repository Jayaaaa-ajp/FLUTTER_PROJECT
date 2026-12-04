part of 'ember.dart';

class HoldBooking2VariablesBuilder {
  String code;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  int players;
  int paddles;
  Optional<String> _note = Optional.optional(nativeFromJson, nativeToJson);
  int courtTotal;
  int paddleTotal;
  int total;

  final FirebaseDataConnect _dataConnect;  HoldBooking2VariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  HoldBooking2VariablesBuilder(this._dataConnect, {required  this.code,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.players,required  this.paddles,required  this.courtTotal,required  this.paddleTotal,required  this.total,});
  Deserializer<HoldBooking2Data> dataDeserializer = (dynamic json)  => HoldBooking2Data.fromJson(jsonDecode(json));
  Serializer<HoldBooking2Variables> varsSerializer = (HoldBooking2Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<HoldBooking2Data, HoldBooking2Variables>> execute() {
    return ref().execute();
  }

  MutationRef<HoldBooking2Data, HoldBooking2Variables> ref() {
    HoldBooking2Variables vars= HoldBooking2Variables(code: code,courtId: courtId,date: date,h1: h1,h2: h2,players: players,paddles: paddles,note: _note,courtTotal: courtTotal,paddleTotal: paddleTotal,total: total,);
    return _dataConnect.mutation("HoldBooking2", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class HoldBooking2BookingInsert {
  final String id;
  HoldBooking2BookingInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking2BookingInsert otherTyped = other as HoldBooking2BookingInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking2BookingInsert({
    required this.id,
  });
}

@immutable
class HoldBooking2H1 {
  final String id;
  HoldBooking2H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking2H1 otherTyped = other as HoldBooking2H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking2H1({
    required this.id,
  });
}

@immutable
class HoldBooking2H2 {
  final String id;
  HoldBooking2H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking2H2 otherTyped = other as HoldBooking2H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking2H2({
    required this.id,
  });
}

@immutable
class HoldBooking2Data {
  final int bookingHour_deleteMany;
  final int mine;
  final int mineHours;
  final HoldBooking2BookingInsert booking_insert;
  final HoldBooking2H1 h1;
  final HoldBooking2H2 h2;
  HoldBooking2Data.fromJson(dynamic json):
  
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  mine = nativeFromJson<int>(json['mine']),
  mineHours = nativeFromJson<int>(json['mineHours']),
  booking_insert = HoldBooking2BookingInsert.fromJson(json['booking_insert']),
  h1 = HoldBooking2H1.fromJson(json['h1']),
  h2 = HoldBooking2H2.fromJson(json['h2']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking2Data otherTyped = other as HoldBooking2Data;
    return bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    mine == otherTyped.mine && 
    mineHours == otherTyped.mineHours && 
    booking_insert == otherTyped.booking_insert && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHour_deleteMany.hashCode, mine.hashCode, mineHours.hashCode, booking_insert.hashCode, h1.hashCode, h2.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['mine'] = nativeToJson<int>(mine);
    json['mineHours'] = nativeToJson<int>(mineHours);
    json['booking_insert'] = booking_insert.toJson();
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    return json;
  }

  HoldBooking2Data({
    required this.bookingHour_deleteMany,
    required this.mine,
    required this.mineHours,
    required this.booking_insert,
    required this.h1,
    required this.h2,
  });
}

@immutable
class HoldBooking2Variables {
  final String code;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final int players;
  final int paddles;
  late final Optional<String>note;
  final int courtTotal;
  final int paddleTotal;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  HoldBooking2Variables.fromJson(Map<String, dynamic> json):
  
  code = nativeFromJson<String>(json['code']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
  players = nativeFromJson<int>(json['players']),
  paddles = nativeFromJson<int>(json['paddles']),
  courtTotal = nativeFromJson<int>(json['courtTotal']),
  paddleTotal = nativeFromJson<int>(json['paddleTotal']),
  total = nativeFromJson<int>(json['total']) {
  
  
  
  
  
  
  
  
  
    note = Optional.optional(nativeFromJson, nativeToJson);
    note.value = json['note'] == null ? null : nativeFromJson<String>(json['note']);
  
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking2Variables otherTyped = other as HoldBooking2Variables;
    return code == otherTyped.code && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    note == otherTyped.note && 
    courtTotal == otherTyped.courtTotal && 
    paddleTotal == otherTyped.paddleTotal && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, players.hashCode, paddles.hashCode, note.hashCode, courtTotal.hashCode, paddleTotal.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['players'] = nativeToJson<int>(players);
    json['paddles'] = nativeToJson<int>(paddles);
    if(note.state == OptionalState.set) {
      json['note'] = note.toJson();
    }
    json['courtTotal'] = nativeToJson<int>(courtTotal);
    json['paddleTotal'] = nativeToJson<int>(paddleTotal);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  HoldBooking2Variables({
    required this.code,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.players,
    required this.paddles,
    required this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
  });
}

