import 'dart:io';

import 'package:flutter_learning/pages/item_list.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/list_model.dart';
import '../pages/itemList.dart';

class DatabaseHelper {
  static late DatabaseHelper _databaseHelper ;
  static late Database _database;

  DatabaseHelper._createInstance();

  factory DatabaseHelper(){
      _databaseHelper = DatabaseHelper._createInstance();
    return _databaseHelper;
  }

  Future<Database> initializeDatabse() async{
    Directory directory = await getApplicationDocumentsDirectory();
    String path = directory.path +'test.db';
    var ourDatabase = await openDatabase(path,version: 1, onCreate: _createDb);
    return ourDatabase;
  }

  Future<Database> get database async{
    _database = await initializeDatabse();
    return _database;
  }

  Future<List<ItemToDoList>> getAllData() async {
    Database db = await database;
    var result = await db.query("tab", orderBy: "taskName ASC");
    List<ItemToDoList> list = result.isNotEmpty
        ? result.map((e) => ItemToDoList.fromMapObject(e)).toList()
        : [];
    return list;
  }


  Future<int> insertTask(ItemToDoList item) async{
    Database db = await this.database;
    var result = db.insert("tab", item.toMap());
    return result;
  }

  Future<int> updateTask(ItemToDoList item) async{
    Database db = await this.database;
    var result = db.update("tab", item.toMap(), where: 'id = ?', whereArgs: [item.id]);
    return result;
  }


  Future<int> deleteTask(int id) async{
    Database db = await this.database;
    var result = db.delete('tab', where: 'id = ?', whereArgs: [id]);
    return result;
  }

  void _createDb(Database db, int newVersion) async{
    await db.execute('CREATE TABLE IF NOT EXISTS tab(id INTEGER PRIMARY KEY AUTOINCREMENT, taskName TEXT, isCompleted INTEGER)');

  }
}