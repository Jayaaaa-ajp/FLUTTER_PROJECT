part of 'ember.dart';

class AdminBlockHoursVariablesBuilder {
  String courtId;
  DateTime date;
  List<int> hours;
  String reason;

  final FirebaseDataConnect _dataConnect;
  AdminBlockHoursVariablesBuilder(this._dataConnect, {required  this.courtId,required  this.date,required  this.hours,required  this.reason,});
  Deserializer<AdminBlockHoursData> dataDeserializer = (dynamic json)  => AdminBlockHoursData.fromJson(jsonDecode(json));
  Serializer<AdminBlockHoursVariables> varsSerializer = (AdminBlockHoursVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminBlockHoursData, AdminBlockHoursVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminBlockHoursData, AdminBlockHoursVariables> ref() {
    AdminBlockHoursVariables vars= AdminBlockHoursVariables(courtId: courtId,date: date,hours: hours,reason: reason,);
    return _dataConnect.mutation("AdminBlockHours", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminBlockHoursData {
  final int? execute_;
  AdminBlockHoursData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBlockHoursData otherTyped = other as AdminBlockHoursData;
    return execute_ == otherTyped.execute_;
    
  }
  @override
  int get hashCode => execute_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (execute_ != null) {
      json['_execute'] = nativeToJson<int?>(execute_);
    }
    return json;
  }

  AdminBlockHoursData({
    this.execute_,
  });
}

@immutable
class AdminBlockHoursVariables {
  final String courtId;
  final DateTime date;
  final List<int> hours;
  final String reason;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminBlockHoursVariables.fromJson(Map<String, dynamic> json):
  
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  hours = (json['hours'] as List<dynamic>)
        .map((e) => nativeFromJson<int>(e))
        .toList(),
  reason = nativeFromJson<String>(json['reason']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminBlockHoursVariables otherTyped = other as AdminBlockHoursVariables;
    return courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    hours == otherTyped.hours && 
    reason == otherTyped.reason;
    
  }
  @override
  int get hashCode => Object.hashAll([courtId.hashCode, date.hashCode, hours.hashCode, reason.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['hours'] = hours.map((e) => nativeToJson<int>(e)).toList();
    json['reason'] = nativeToJson<String>(reason);
    return json;
  }

  AdminBlockHoursVariables({
    required this.courtId,
    required this.date,
    required this.hours,
    required this.reason,
  });
}

