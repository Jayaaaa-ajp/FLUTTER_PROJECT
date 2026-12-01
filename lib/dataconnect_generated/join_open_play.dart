part of 'ember.dart';

class JoinOpenPlayVariablesBuilder {
  String openPlayId;
  int heads;
  int amount;
  String payMethod;
  String image;

  final FirebaseDataConnect _dataConnect;
  JoinOpenPlayVariablesBuilder(this._dataConnect, {required  this.openPlayId,required  this.heads,required  this.amount,required  this.payMethod,required  this.image,});
  Deserializer<JoinOpenPlayData> dataDeserializer = (dynamic json)  => JoinOpenPlayData.fromJson(jsonDecode(json));
  Serializer<JoinOpenPlayVariables> varsSerializer = (JoinOpenPlayVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<JoinOpenPlayData, JoinOpenPlayVariables>> execute() {
    return ref().execute();
  }

  MutationRef<JoinOpenPlayData, JoinOpenPlayVariables> ref() {
    JoinOpenPlayVariables vars= JoinOpenPlayVariables(openPlayId: openPlayId,heads: heads,amount: amount,payMethod: payMethod,image: image,);
    return _dataConnect.mutation("JoinOpenPlay", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class JoinOpenPlayData {
  final int? execute_;
  JoinOpenPlayData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinOpenPlayData otherTyped = other as JoinOpenPlayData;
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

  JoinOpenPlayData({
    this.execute_,
  });
}

@immutable
class JoinOpenPlayVariables {
  final String openPlayId;
  final int heads;
  final int amount;
  final String payMethod;
  final String image;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  JoinOpenPlayVariables.fromJson(Map<String, dynamic> json):
  
  openPlayId = nativeFromJson<String>(json['openPlayId']),
  heads = nativeFromJson<int>(json['heads']),
  amount = nativeFromJson<int>(json['amount']),
  payMethod = nativeFromJson<String>(json['payMethod']),
  image = nativeFromJson<String>(json['image']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final JoinOpenPlayVariables otherTyped = other as JoinOpenPlayVariables;
    return openPlayId == otherTyped.openPlayId && 
    heads == otherTyped.heads && 
    amount == otherTyped.amount && 
    payMethod == otherTyped.payMethod && 
    image == otherTyped.image;
    
  }
  @override
  int get hashCode => Object.hashAll([openPlayId.hashCode, heads.hashCode, amount.hashCode, payMethod.hashCode, image.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['openPlayId'] = nativeToJson<String>(openPlayId);
    json['heads'] = nativeToJson<int>(heads);
    json['amount'] = nativeToJson<int>(amount);
    json['payMethod'] = nativeToJson<String>(payMethod);
    json['image'] = nativeToJson<String>(image);
    return json;
  }

  JoinOpenPlayVariables({
    required this.openPlayId,
    required this.heads,
    required this.amount,
    required this.payMethod,
    required this.image,
  });
}

