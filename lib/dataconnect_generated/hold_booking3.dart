part of 'ember.dart';

class HoldBooking3VariablesBuilder {
  String code;
  String courtId;
  DateTime date;
  int h1;
  int h2;
  int h3;
  int players;
  int paddles;
  Optional<String> _note = Optional.optional(nativeFromJson, nativeToJson);
  int courtTotal;
  int paddleTotal;
  int total;

  final FirebaseDataConnect _dataConnect;  HoldBooking3VariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  HoldBooking3VariablesBuilder(this._dataConnect, {required  this.code,required  this.courtId,required  this.date,required  this.h1,required  this.h2,required  this.h3,required  this.players,required  this.paddles,required  this.courtTotal,required  this.paddleTotal,required  this.total,});
  Deserializer<HoldBooking3Data> dataDeserializer = (dynamic json)  => HoldBooking3Data.fromJson(jsonDecode(json));
  Serializer<HoldBooking3Variables> varsSerializer = (HoldBooking3Variables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<HoldBooking3Data, HoldBooking3Variables>> execute() {
    return ref().execute();
  }

  MutationRef<HoldBooking3Data, HoldBooking3Variables> ref() {
    HoldBooking3Variables vars= HoldBooking3Variables(code: code,courtId: courtId,date: date,h1: h1,h2: h2,h3: h3,players: players,paddles: paddles,note: _note,courtTotal: courtTotal,paddleTotal: paddleTotal,total: total,);
    return _dataConnect.mutation("HoldBooking3", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class HoldBooking3BookingInsert {
  final String id;
  HoldBooking3BookingInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking3BookingInsert otherTyped = other as HoldBooking3BookingInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking3BookingInsert({
    required this.id,
  });
}

@immutable
class HoldBooking3H1 {
  final String id;
  HoldBooking3H1.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking3H1 otherTyped = other as HoldBooking3H1;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking3H1({
    required this.id,
  });
}

@immutable
class HoldBooking3H2 {
  final String id;
  HoldBooking3H2.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking3H2 otherTyped = other as HoldBooking3H2;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking3H2({
    required this.id,
  });
}

@immutable
class HoldBooking3H3 {
  final String id;
  HoldBooking3H3.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking3H3 otherTyped = other as HoldBooking3H3;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  HoldBooking3H3({
    required this.id,
  });
}

@immutable
class HoldBooking3Data {
  final int bookingHour_deleteMany;
  final int mine;
  final int mineHours;
  final HoldBooking3BookingInsert booking_insert;
  final HoldBooking3H1 h1;
  final HoldBooking3H2 h2;
  final HoldBooking3H3 h3;
  HoldBooking3Data.fromJson(dynamic json):
  
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']),
  mine = nativeFromJson<int>(json['mine']),
  mineHours = nativeFromJson<int>(json['mineHours']),
  booking_insert = HoldBooking3BookingInsert.fromJson(json['booking_insert']),
  h1 = HoldBooking3H1.fromJson(json['h1']),
  h2 = HoldBooking3H2.fromJson(json['h2']),
  h3 = HoldBooking3H3.fromJson(json['h3']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final HoldBooking3Data otherTyped = other as HoldBooking3Data;
    return bookingHour_deleteMany == otherTyped.bookingHour_deleteMany && 
    mine == otherTyped.mine && 
    mineHours == otherTyped.mineHours && 
    booking_insert == otherTyped.booking_insert && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3;
    
  }
  @override
  int get hashCode => Object.hashAll([bookingHour_deleteMany.hashCode, mine.hashCode, mineHours.hashCode, booking_insert.hashCode, h1.hashCode, h2.hashCode, h3.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    json['mine'] = nativeToJson<int>(mine);
    json['mineHours'] = nativeToJson<int>(mineHours);
    json['booking_insert'] = booking_insert.toJson();
    json['h1'] = h1.toJson();
    json['h2'] = h2.toJson();
    json['h3'] = h3.toJson();
    return json;
  }

  HoldBooking3Data({
    required this.bookingHour_deleteMany,
    required this.mine,
    required this.mineHours,
    required this.booking_insert,
    required this.h1,
    required this.h2,
    required this.h3,
  });
}

@immutable
class HoldBooking3Variables {
  final String code;
  final String courtId;
  final DateTime date;
  final int h1;
  final int h2;
  final int h3;
  final int players;
  final int paddles;
  late final Optional<String>note;
  final int courtTotal;
  final int paddleTotal;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  HoldBooking3Variables.fromJson(Map<String, dynamic> json):
  
  code = nativeFromJson<String>(json['code']),
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  h1 = nativeFromJson<int>(json['h1']),
  h2 = nativeFromJson<int>(json['h2']),
  h3 = nativeFromJson<int>(json['h3']),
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

    final HoldBooking3Variables otherTyped = other as HoldBooking3Variables;
    return code == otherTyped.code && 
    courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    h1 == otherTyped.h1 && 
    h2 == otherTyped.h2 && 
    h3 == otherTyped.h3 && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    note == otherTyped.note && 
    courtTotal == otherTyped.courtTotal && 
    paddleTotal == otherTyped.paddleTotal && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([code.hashCode, courtId.hashCode, date.hashCode, h1.hashCode, h2.hashCode, h3.hashCode, players.hashCode, paddles.hashCode, note.hashCode, courtTotal.hashCode, paddleTotal.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['code'] = nativeToJson<String>(code);
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['h1'] = nativeToJson<int>(h1);
    json['h2'] = nativeToJson<int>(h2);
    json['h3'] = nativeToJson<int>(h3);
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

  HoldBooking3Variables({
    required this.code,
    required this.courtId,
    required this.date,
    required this.h1,
    required this.h2,
    required this.h3,
    required this.players,
    required this.paddles,
    required this.note,
    required this.courtTotal,
    required this.paddleTotal,
    required this.total,
  });
}

