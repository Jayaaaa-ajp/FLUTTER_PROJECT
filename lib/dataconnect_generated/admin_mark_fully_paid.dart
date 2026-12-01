part of 'ember.dart';

class AdminMarkFullyPaidVariablesBuilder {
  String id;
  int total;

  final FirebaseDataConnect _dataConnect;
  AdminMarkFullyPaidVariablesBuilder(this._dataConnect, {required  this.id,required  this.total,});
  Deserializer<AdminMarkFullyPaidData> dataDeserializer = (dynamic json)  => AdminMarkFullyPaidData.fromJson(jsonDecode(json));
  Serializer<AdminMarkFullyPaidVariables> varsSerializer = (AdminMarkFullyPaidVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminMarkFullyPaidData, AdminMarkFullyPaidVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminMarkFullyPaidData, AdminMarkFullyPaidVariables> ref() {
    AdminMarkFullyPaidVariables vars= AdminMarkFullyPaidVariables(id: id,total: total,);
    return _dataConnect.mutation("AdminMarkFullyPaid", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminMarkFullyPaidBookingUpdate {
  final String id;
  AdminMarkFullyPaidBookingUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkFullyPaidBookingUpdate otherTyped = other as AdminMarkFullyPaidBookingUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminMarkFullyPaidBookingUpdate({
    required this.id,
  });
}

@immutable
class AdminMarkFullyPaidData {
  final AdminMarkFullyPaidBookingUpdate? booking_update;
  AdminMarkFullyPaidData.fromJson(dynamic json):
  
  booking_update = json['booking_update'] == null ? null : AdminMarkFullyPaidBookingUpdate.fromJson(json['booking_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkFullyPaidData otherTyped = other as AdminMarkFullyPaidData;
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

  AdminMarkFullyPaidData({
    this.booking_update,
  });
}

@immutable
class AdminMarkFullyPaidVariables {
  final String id;
  final int total;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminMarkFullyPaidVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  total = nativeFromJson<int>(json['total']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminMarkFullyPaidVariables otherTyped = other as AdminMarkFullyPaidVariables;
    return id == otherTyped.id && 
    total == otherTyped.total;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, total.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['total'] = nativeToJson<int>(total);
    return json;
  }

  AdminMarkFullyPaidVariables({
    required this.id,
    required this.total,
  });
}

