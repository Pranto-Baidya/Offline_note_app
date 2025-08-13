

import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';


class DatabaseConnection{

  static Database? _db;

  Future<Database> getDB()async{
    if(_db!=null){
      return _db!;
    }
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB()async{
    Directory appDirectory = await getApplicationDocumentsDirectory();
    String dirPath = join(appDirectory.path,"noteDB.db");
    return await openDatabase(
      dirPath,
      version: 1,
      onCreate: _createTable
    );
  }

  void _createTable(Database db, int version)async{
    await db.execute(
      '''
       CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        description TEXT,
        createdDate TEXT
       )
      '''
    );
  }

  Future<int> insertNote(Map<String,dynamic> note)async{
    final dbClient = await getDB();
    return await dbClient.insert('notes', note);
  }

  Future<List<Map<String, dynamic>>> getNote()async{
    final dbClient = await getDB();
    return await dbClient.query('notes');
  }

  Future<int> updateNote(int id, Map<String,dynamic> note)async{
    final dbClient = await getDB();
    return await dbClient.update('notes', note, where: 'id=?',whereArgs: [id]);
  }

  Future<int> deleteNote(int id)async{
    final dbClient = await getDB();
    return await dbClient.delete('notes',where: 'id=?',whereArgs: [id]);
  }

}