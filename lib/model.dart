

class NoteModel{

  final int? id;
  final String title;
  final String description;
  final DateTime? createdDate;

  NoteModel({this.id, required this.title, required this.description, this.createdDate});

  Map<String,dynamic> toMap(){
    return {
      'id' : id,
      'title' :title,
      'description' : description,
      'createdDate': createdDate?.toIso8601String(),
    };
  }

  factory NoteModel.fromMap(Map<String,dynamic>map){
    return NoteModel(
        id: map['id'],
        title: map['title'],
        description: map['description'],
        createdDate: map['createdDate']!=null ? DateTime.parse(map['createdDate']):null
    );
  }

}