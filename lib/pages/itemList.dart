import 'package:flutter/material.dart';

class ItemToDoList {
  String? _taskName;
  bool? _isCompleted;
  int? _id;

  ItemToDoList(this._taskName, this._isCompleted);
  ItemToDoList.withId(this._taskName, this._isCompleted, this._id);

  String? get taskName => _taskName;
  int? get id => _id;
  bool? get isCompleted => _isCompleted;

  set taskName(String? taskName){
    this._taskName = taskName;
  }

  set isCompleted(bool? value){
    this._isCompleted = value;
  }

  Map<String, dynamic> toMap(){
    var map = Map<String, dynamic> ();
    map['id'] = _id;
    map['taskName'] = _taskName;
    map['isCompleted'] = (_isCompleted ?? false) ? 1 : 0;
    return map;
  }

  ItemToDoList.fromMapObject (Map<String, dynamic> map){
    this._id = map['id'];
    this._isCompleted = map['isCompleted'] == 1;
    this._taskName = map['taskName'];
  }
}