class ModelOfList{
  String? _name;
  String? _id;
  String? _sreni;

  ModelOfList(this._name,  [this._sreni]);
  ModelOfList.withId(this._name, this._id, [this._sreni]);

  String? get name => _name;
  String? get id => _id;
  String? get sreni => _sreni;


  // set name(String newName){
  //   if(newName != null){
  //     this._name = newName;
  //   }
  // }

  Map<String, dynamic> toMap(){
    var map = Map<String, dynamic> ();
    map['id'] = _id;
    map['name'] = _name;
    map['sreni'] = _sreni;
    return map;
  }

  ModelOfList.fromMapObject(Map<String, dynamic> map){
    this._id = map['id'];
    this._name = map['name'];
    this._sreni = map['sreni'];
  }
}
