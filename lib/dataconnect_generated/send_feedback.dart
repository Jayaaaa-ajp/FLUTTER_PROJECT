part of 'ember.dart';

class SendFeedbackVariablesBuilder {
  int rating;
  Optional<List<String>> _tags = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));
  Optional<String> _message = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  SendFeedbackVariablesBuilder tags(List<String>? t) {
   _tags.value = t;
   return this;
  }
  SendFeedbackVariablesBuilder message(String? t) {
   _message.value = t;
   return this;
  }

  SendFeedbackVariablesBuilder(this._dataConnect, {required  this.rating,});
  Deserializer<SendFeedbackData> dataDeserializer = (dynamic json)  => SendFeedbackData.fromJson(jsonDecode(json));
  Serializer<SendFeedbackVariables> varsSerializer = (SendFeedbackVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SendFeedbackData, SendFeedbackVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SendFeedbackData, SendFeedbackVariables> ref() {
    SendFeedbackVariables vars= SendFeedbackVariables(rating: rating,tags: _tags,message: _message,);
    return _dataConnect.mutation("SendFeedback", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SendFeedbackFeedbackInsert {
  final String id;
  SendFeedbackFeedbackInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFeedbackFeedbackInsert otherTyped = other as SendFeedbackFeedbackInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SendFeedbackFeedbackInsert({
    required this.id,
  });
}

@immutable
class SendFeedbackData {
  final SendFeedbackFeedbackInsert feedback_insert;
  SendFeedbackData.fromJson(dynamic json):
  
  feedback_insert = SendFeedbackFeedbackInsert.fromJson(json['feedback_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFeedbackData otherTyped = other as SendFeedbackData;
    return feedback_insert == otherTyped.feedback_insert;
    
  }
  @override
  int get hashCode => feedback_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['feedback_insert'] = feedback_insert.toJson();
    return json;
  }

  SendFeedbackData({
    required this.feedback_insert,
  });
}

@immutable
class SendFeedbackVariables {
  final int rating;
  late final Optional<List<String>>tags;
  late final Optional<String>message;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SendFeedbackVariables.fromJson(Map<String, dynamic> json):
  
  rating = nativeFromJson<int>(json['rating']) {
  
  
  
    tags = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));
    tags.value = json['tags'] == null ? null : (json['tags'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  
  
    message = Optional.optional(nativeFromJson, nativeToJson);
    message.value = json['message'] == null ? null : nativeFromJson<String>(json['message']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SendFeedbackVariables otherTyped = other as SendFeedbackVariables;
    return rating == otherTyped.rating && 
    tags == otherTyped.tags && 
    message == otherTyped.message;
    
  }
  @override
  int get hashCode => Object.hashAll([rating.hashCode, tags.hashCode, message.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['rating'] = nativeToJson<int>(rating);
    if(tags.state == OptionalState.set) {
      json['tags'] = tags.toJson();
    }
    if(message.state == OptionalState.set) {
      json['message'] = message.toJson();
    }
    return json;
  }

  SendFeedbackVariables({
    required this.rating,
    required this.tags,
    required this.message,
  });
}

