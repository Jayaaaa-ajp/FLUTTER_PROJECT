part of 'ember.dart';

class DeleteMyAccountVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  DeleteMyAccountVariablesBuilder(this._dataConnect, );
  Deserializer<DeleteMyAccountData> dataDeserializer = (dynamic json)  => DeleteMyAccountData.fromJson(jsonDecode(json));
  
  Future<OperationResult<DeleteMyAccountData, void>> execute() {
    return ref().execute();
  }

  MutationRef<DeleteMyAccountData, void> ref() {
    
    return _dataConnect.mutation("DeleteMyAccount", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class DeleteMyAccountData {
  final int? execute_;
  DeleteMyAccountData.fromJson(dynamic json):
  
  execute_ = json['_execute'] == null ? null : nativeFromJson<int>(json['_execute']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeleteMyAccountData otherTyped = other as DeleteMyAccountData;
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

  DeleteMyAccountData({
    this.execute_,
  });
}

