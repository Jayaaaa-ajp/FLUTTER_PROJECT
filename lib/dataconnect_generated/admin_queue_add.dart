part of 'ember.dart';

class AdminQueueAddVariablesBuilder {
  String name;
  Optional<String> _phone = Optional.optional(nativeFromJson, nativeToJson);
  int hours;
  DateTime date;

  final FirebaseDataConnect _dataConnect;  AdminQueueAddVariablesBuilder phone(String? t) {
   _phone.value = t;
   return this;
  }

  AdminQueueAddVariablesBuilder(this._dataConnect, {required  this.name,required  this.hours,required  this.date,});
  Deserializer<AdminQueueAddData> dataDeserializer = (dynamic json)  => AdminQueueAddData.fromJson(jsonDecode(json));
  Serializer<AdminQueueAddVariables> varsSerializer = (AdminQueueAddVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminQueueAddData, AdminQueueAddVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminQueueAddData, AdminQueueAddVariables> ref() {
    AdminQueueAddVariables vars= AdminQueueAddVariables(name: name,phone: _phone,hours: hours,date: date,);
    return _dataConnect.mutation("AdminQueueAdd", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminQueueAddQueueEntryInsert {
  final String id;
  AdminQueueAddQueueEntryInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueAddQueueEntryInsert otherTyped = other as AdminQueueAddQueueEntryInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AdminQueueAddQueueEntryInsert({
    required this.id,
  });
}

@immutable
class AdminQueueAddData {
  final AdminQueueAddQueueEntryInsert queueEntry_insert;
  AdminQueueAddData.fromJson(dynamic json):
  
  queueEntry_insert = AdminQueueAddQueueEntryInsert.fromJson(json['queueEntry_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueAddData otherTyped = other as AdminQueueAddData;
    return queueEntry_insert == otherTyped.queueEntry_insert;
    
  }
  @override
  int get hashCode => queueEntry_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['queueEntry_insert'] = queueEntry_insert.toJson();
    return json;
  }

  AdminQueueAddData({
    required this.queueEntry_insert,
  });
}

@immutable
class AdminQueueAddVariables {
  final String name;
  late final Optional<String>phone;
  final int hours;
  final DateTime date;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminQueueAddVariables.fromJson(Map<String, dynamic> json):
  
  name = nativeFromJson<String>(json['name']),
  hours = nativeFromJson<int>(json['hours']),
  date = nativeFromJson<DateTime>(json['date']) {
  
  
  
    phone = Optional.optional(nativeFromJson, nativeToJson);
    phone.value = json['phone'] == null ? null : nativeFromJson<String>(json['phone']);
  
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminQueueAddVariables otherTyped = other as AdminQueueAddVariables;
    return name == otherTyped.name && 
    phone == otherTyped.phone && 
    hours == otherTyped.hours && 
    date == otherTyped.date;
    
  }
  @override
  int get hashCode => Object.hashAll([name.hashCode, phone.hashCode, hours.hashCode, date.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['name'] = nativeToJson<String>(name);
    if(phone.state == OptionalState.set) {
      json['phone'] = phone.toJson();
    }
    json['hours'] = nativeToJson<int>(hours);
    json['date'] = nativeToJson<DateTime>(date);
    return json;
  }

  AdminQueueAddVariables({
    required this.name,
    required this.phone,
    required this.hours,
    required this.date,
  });
}

