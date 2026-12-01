part of 'ember.dart';

class ReleaseHoldVariablesBuilder {
  String id;

  final FirebaseDataConnect _dataConnect;
  ReleaseHoldVariablesBuilder(this._dataConnect, {required  this.id,});
  Deserializer<ReleaseHoldData> dataDeserializer = (dynamic json)  => ReleaseHoldData.fromJson(jsonDecode(json));
  Serializer<ReleaseHoldVariables> varsSerializer = (ReleaseHoldVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<ReleaseHoldData, ReleaseHoldVariables>> execute() {
    return ref().execute();
  }

  MutationRef<ReleaseHoldData, ReleaseHoldVariables> ref() {
    ReleaseHoldVariables vars= ReleaseHoldVariables(id: id,);
    return _dataConnect.mutation("ReleaseHold", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ReleaseHoldBookingUpdate {
  final String id;
  ReleaseHoldBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ReleaseHoldBookingUpdate otherTyped = other as ReleaseHoldBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ReleaseHoldBookingUpdate({
    required this.id,
  });
}

@immutable
class ReleaseHoldData {
  final ReleaseHoldBookingUpdate? booking_update;
  final int bookingHour_deleteMany;
  ReleaseHoldData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : ReleaseHoldBookingUpdate.fromJson(json['booking_update']),
  bookingHour_deleteMany = nativeFromJson<int>(json['bookingHour_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ReleaseHoldData otherTyped = other as ReleaseHoldData;
    return booking_update == otherTyped.booking_update && 
    bookingHour_deleteMany == otherTyped.bookingHour_deleteMany;
    
  }
  @override
  int get hashCode => Object.hashAll([booking_update.hashCode, bookingHour_deleteMany.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (booking_update != null) {
      json['booking_update'] = booking_update!.toJson();
    }
    json['bookingHour_deleteMany'] = nativeToJson<int>(bookingHour_deleteMany);
    return json;
  }

  ReleaseHoldData({
    this.booking_update,
    required this.bookingHour_deleteMany,
  });
}

@immutable
class ReleaseHoldVariables {
  final String id;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ReleaseHoldVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ReleaseHoldVariables otherTyped = other as ReleaseHoldVariables;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ReleaseHoldVariables({
    required this.id,
  });
}

