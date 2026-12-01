part of 'ember.dart';

class AdminUnblockHoursVariablesBuilder {
  List<String> ids;

  final FirebaseDataConnect _dataConnect;
  AdminUnblockHoursVariablesBuilder(this._dataConnect, {required  this.ids,});
  Deserializer<AdminUnblockHoursData> dataDeserializer = (dynamic json)  => AdminUnblockHoursData.fromJson(jsonDecode(json));
  Serializer<AdminUnblockHoursVariables> varsSerializer = (AdminUnblockHoursVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminUnblockHoursData, AdminUnblockHoursVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminUnblockHoursData, AdminUnblockHoursVariables> ref() {
    AdminUnblockHoursVariables vars= AdminUnblockHoursVariables(ids: ids,);
    return _dataConnect.mutation("AdminUnblockHours", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminUnblockHoursData {
  final int blockedHour_deleteMany;
  AdminUnblockHoursData.fromJson(dynamic json):
  
  blockedHour_deleteMany = nativeFromJson<int>(json['blockedHour_deleteMany']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminUnblockHoursData otherTyped = other as AdminUnblockHoursData;
    return blockedHour_deleteMany == otherTyped.blockedHour_deleteMany;
    
  }
  @override
  int get hashCode => blockedHour_deleteMany.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['blockedHour_deleteMany'] = nativeToJson<int>(blockedHour_deleteMany);
    return json;
  }

  AdminUnblockHoursData({
    required this.blockedHour_deleteMany,
  });
}

@immutable
class AdminUnblockHoursVariables {
  final List<String> ids;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminUnblockHoursVariables.fromJson(Map<String, dynamic> json):
  
  ids = (json['ids'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminUnblockHoursVariables otherTyped = other as AdminUnblockHoursVariables;
    return ids == otherTyped.ids;
    
  }
  @override
  int get hashCode => ids.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['ids'] = ids.map((e) => nativeToJson<String>(e)).toList();
    return json;
  }

  AdminUnblockHoursVariables({
    required this.ids,
  });
}

