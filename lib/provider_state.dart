

import 'package:dictionary/database/db_connection.dart';
import 'package:dictionary/model.dart';
import 'package:flutter/cupertino.dart';

class ProviderState extends ChangeNotifier{

  final DatabaseConnection _databaseConnection = DatabaseConnection();

  List<NoteModel> _noteList = [];

  List<NoteModel> get noteList => _noteList;

  List<NoteModel> _searchNotes = [];

  List<NoteModel> get searchNotes => _searchNotes;

  Future<void> getSearchedNotes(String query)async{
    if(query.isEmpty){
      _searchNotes = [];
    }
    else{
     _searchNotes = _noteList.where((note)=>note.title.toLowerCase().contains(query.toLowerCase())).toList();
     notifyListeners();
    }
  }

  void clearSearch() {
    searchNotes.clear();
    notifyListeners();
  }

  Future<void> fetchNotes()async{
    final notesFromDB = await _databaseConnection.getNote();
    _noteList = notesFromDB.map((i)=>NoteModel.fromMap(i)).toList();
    notifyListeners();
  }

  Future<void> addNote(NoteModel notes)async{
    await _databaseConnection.insertNote(notes.toMap());
    notifyListeners();
    fetchNotes();
  }

  Future<void> editNote(NoteModel notes)async{
    await _databaseConnection.updateNote(notes.id!, notes.toMap());
    notifyListeners();
    fetchNotes();
  }

  Future<void> deleteNote(int id)async{
    await _databaseConnection.deleteNote(id);
    notifyListeners();
    fetchNotes();
  }

}