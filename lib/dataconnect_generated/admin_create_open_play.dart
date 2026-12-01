part of 'ember.dart';

class AdminCreateOpenPlayVariablesBuilder {
  String courtId;
  DateTime date;
  int startHour;
  int hours;
  int maxPlayers;
  String level;
  int price;

  final FirebaseDataConnect _dataConnect;
  AdminCreateOpenPlayVariablesBuilder(this._dataConnect, {required  this.courtId,required  this.date,required  this.startHour,required  this.hours,required  this.maxPlayers,required  this.level,required  this.price,});
  Deserializer<AdminCreateOpenPlayData> dataDeserializer = (dynamic json)  => AdminCreateOpenPlayData.fromJson(jsonDecode(json));
  Serializer<AdminCreateOpenPlayVariables> varsSerializer = (AdminCreateOpenPlayVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminCreateOpenPlayData, AdminCreateOpenPlayVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminCreateOpenPlayData, AdminCreateOpenPlayVariables> ref() {
    AdminCreateOpenPlayVariables vars= AdminCreateOpenPlayVariables(courtId: courtId,date: date,startHour: startHour,hours: hours,maxPlayers: maxPlayers,level: level,price: price,);
    return _dataConnect.mutation("AdminCreateOpenPlay", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminCreateOpenPlayData {
  final int? execute_;
  AdminCreateOpenPlayData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCreateOpenPlayData otherTyped = other as AdminCreateOpenPlayData;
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

  AdminCreateOpenPlayData({
    this.execute_,
  });
}

@immutable
class AdminCreateOpenPlayVariables {
  final String courtId;
  final DateTime date;
  final int startHour;
  final int hours;
  final int maxPlayers;
  final String level;
  final int price;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminCreateOpenPlayVariables.fromJson(Map<String, dynamic> json):
  
  courtId = nativeFromJson<String>(json['courtId']),
  date = nativeFromJson<DateTime>(json['date']),
  startHour = nativeFromJson<int>(json['startHour']),
  hours = nativeFromJson<int>(json['hours']),
  maxPlayers = nativeFromJson<int>(json['maxPlayers']),
  level = nativeFromJson<String>(json['level']),
  price = nativeFromJson<int>(json['price']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminCreateOpenPlayVariables otherTyped = other as AdminCreateOpenPlayVariables;
    return courtId == otherTyped.courtId && 
    date == otherTyped.date && 
    startHour == otherTyped.startHour && 
    hours == otherTyped.hours && 
    maxPlayers == otherTyped.maxPlayers && 
    level == otherTyped.level && 
    price == otherTyped.price;
    
  }
  @override
  int get hashCode => Object.hashAll([courtId.hashCode, date.hashCode, startHour.hashCode, hours.hashCode, maxPlayers.hashCode, level.hashCode, price.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['courtId'] = nativeToJson<String>(courtId);
    json['date'] = nativeToJson<DateTime>(date);
    json['startHour'] = nativeToJson<int>(startHour);
    json['hours'] = nativeToJson<int>(hours);
    json['maxPlayers'] = nativeToJson<int>(maxPlayers);
    json['level'] = nativeToJson<String>(level);
    json['price'] = nativeToJson<int>(price);
    return json;
  }

  AdminCreateOpenPlayVariables({
    required this.courtId,
    required this.date,
    required this.startHour,
    required this.hours,
    required this.maxPlayers,
    required this.level,
    required this.price,
  });
}

