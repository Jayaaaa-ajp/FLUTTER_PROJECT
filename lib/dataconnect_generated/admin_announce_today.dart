part of 'ember.dart';

class AdminAnnounceTodayVariablesBuilder {
  String title;
  String message;
  DateTime date;

  final FirebaseDataConnect _dataConnect;
  AdminAnnounceTodayVariablesBuilder(this._dataConnect, {required  this.title,required  this.message,required  this.date,});
  Deserializer<AdminAnnounceTodayData> dataDeserializer = (dynamic json)  => AdminAnnounceTodayData.fromJson(jsonDecode(json));
  Serializer<AdminAnnounceTodayVariables> varsSerializer = (AdminAnnounceTodayVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AdminAnnounceTodayData, AdminAnnounceTodayVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AdminAnnounceTodayData, AdminAnnounceTodayVariables> ref() {
    AdminAnnounceTodayVariables vars= AdminAnnounceTodayVariables(title: title,message: message,date: date,);
    return _dataConnect.mutation("AdminAnnounceToday", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AdminAnnounceTodayData {
  final int? execute_;
  AdminAnnounceTodayData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnounceTodayData otherTyped = other as AdminAnnounceTodayData;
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

  AdminAnnounceTodayData({
    this.execute_,
  });
}

@immutable
class AdminAnnounceTodayVariables {
  final String title;
  final String message;
  final DateTime date;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AdminAnnounceTodayVariables.fromJson(Map<String, dynamic> json):
  
  title = nativeFromJson<String>(json['title']),
  message = nativeFromJson<String>(json['message']),
  date = nativeFromJson<DateTime>(json['date']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AdminAnnounceTodayVariables otherTyped = other as AdminAnnounceTodayVariables;
    return title == otherTyped.title && 
    message == otherTyped.message && 
    date == otherTyped.date;
    
  }
  @override
  int get hashCode => Object.hashAll([title.hashCode, message.hashCode, date.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['title'] = nativeToJson<String>(title);
    json['message'] = nativeToJson<String>(message);
    json['date'] = nativeToJson<DateTime>(date);
    return json;
  }

  AdminAnnounceTodayVariables({
    required this.title,
    required this.message,
    required this.date,
  });
}

