part of 'ember.dart';

class AdminMarkPendingVariablesBuilder {
  String id;
  int amountPaid;

  final FirebaseDataConnect _dataConnect;
  AdminMarkPendingVariablesBuilder(this._dataConnect, {required  this.id,required  this.amountPaid,});
  Deserializer<AdminMarkPendingData> dataDeserializer = (dynamic json)  => AdminMarkPendingData.fromJson(jsonDecode(json));
  Serializer<AdminMarkPendingVariables> varsSerializer = (AdminMarkPendingVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminMarkPendingData, AdminMarkPendingVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminMarkPendingData, AdminMarkPendingVariables> ref() {
    AdminMarkPendingVariables vars= AdminMarkPendingVariables(id: id,amountPaid: amountPaid,);
    return _dataConnect.mutation("AdminMarkPending", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminMarkPendingBookingUpdate {
  final String id;
  AdminMarkPendingBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkPendingBookingUpdate otherTyped = other as AdminMarkPendingBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminMarkPendingBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminMarkPendingData {
  final AdminMarkPendingBookingUpdate? booking_update;
  AdminMarkPendingData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminMarkPendingBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkPendingData otherTyped = other as AdminMarkPendingData;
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

  AdminMarkPendingData({
    this.booking_update,
  });
}

@immutable
class AdminMarkPendingVariables {
  final String id;
  final int amountPaid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminMarkPendingVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  amountPaid = nativeFromJson<int>(json['amountPaid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkPendingVariables otherTyped = other as AdminMarkPendingVariables;
    return id == otherTyped.id && 
    amountPaid == otherTyped.amountPaid;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, amountPaid.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['amountPaid'] = nativeToJson<int>(amountPaid);
    return json;
  }

  AdminMarkPendingVariables({
    required this.id,
    required this.amountPaid,
  });
}

