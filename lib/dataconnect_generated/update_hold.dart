part of 'ember.dart';

class UpdateHoldVariablesBuilder {
  String id;
  int players;
  int paddles;
  Optional<String> _note = Optional.optional(nativeFromJson, nativeToJson);
  int paddleTotal;
  int total;

  final FirebaseDataConnect _dataConnect;  UpdateHoldVariablesBuilder note(String? t) {
   _note.value = t;
   return this;
  }

  UpdateHoldVariablesBuilder(this._dataConnect, {required  this.id,required  this.players,required  this.paddles,required  this.paddleTotal,required  this.total,});
  Deserializer<UpdateHoldData> dataDeserializer = (dynamic json)  => UpdateHoldData.fromJson(jsonDecode(json));
  Serializer<UpdateHoldVariables> varsSerializer = (UpdateHoldVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateHoldData, UpdateHoldVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateHoldData, UpdateHoldVariables> ref() {
    UpdateHoldVariables vars= UpdateHoldVariables(id: id,players: players,paddles: paddles,note: _note,paddleTotal: paddleTotal,total: total,);
    return _dataConnect.mutation("UpdateHold", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateHoldBookingUpdate {
  final String id;
  UpdateHoldBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateHoldBookingUpdate otherTyped = other as UpdateHoldBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  UpdateHoldBookingUpdate({
    required this.id,
  });
}

@immutable
class UpdateHoldData {
  final UpdateHoldBookingUpdate? booking_update;
  UpdateHoldData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : UpdateHoldBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateHoldData otherTyped = other as UpdateHoldData;
    return booking_update == otherTyped.booking_update;
    
  }
  @override
  int get hashCode => booking_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    return json;
  }

  UpdateHoldData({
    this.booking_update,
  });
}

@immutable
class UpdateHoldVariables {
  final String id;
  final int players;
  final int paddles;
  late final Optional<String>note;
  final int paddleTotal;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateHoldVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  players = nativeFromJson<int>(json['players']),
  paddles = nativeFromJson<int>(json['paddles']),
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

    final UpdateHoldVariables otherTyped = other as UpdateHoldVariables;
    return id == otherTyped.id && 
    players == otherTyped.players && 
    paddles == otherTyped.paddles && 
    note == otherTyped.note && 
    paddleTotal == otherTyped.paddleTotal && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, players.hashCode, paddles.hashCode, note.hashCode, paddleTotal.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['players'] = nativeToJson<int>(players);
    json['paddles'] = nativeToJson<int>(paddles);
    if(note.state == OptionalState.set) {
      json['note'] = note.toJson();
    }
    json['paddleTotal'] = nativeToJson<int>(paddleTotal);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  UpdateHoldVariables({
    required this.id,
    required this.players,
    required this.paddles,
    required this.note,
    required this.paddleTotal,
    required this.total,
  });
}

