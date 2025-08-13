



import 'package:dictionary/model.dart';
import 'package:dictionary/provider_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class UpdateNotes extends StatefulWidget {
  final int? id;
  final String title;
  final String description;
  const UpdateNotes({super.key, this.id, required this.title, required this.description});

  @override
  State<UpdateNotes> createState() => _UpdateNotesState();
}

class _UpdateNotesState extends State<UpdateNotes> {

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    _titleController.text = widget.title;
    _descriptionController.text = widget.description;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Text(AppLocalizations.of(context)!.updateNotes,style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500)),
        backgroundColor: Colors.greenAccent.shade400,
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
              child: TextFormField(
                cursorColor: Colors.greenAccent.shade400,
                controller: _titleController,
                validator: (String? value){
                  if(value!.isEmpty){
                    return AppLocalizations.of(context)!.pleaseEnterATitle;
                  }
                  return null;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: theme.inputDecorationTheme.fillColor,
                  prefixIcon: Icon(Icons.title,color: theme.iconTheme.color,),
                  labelText: AppLocalizations.of(context)!.title,
                  labelStyle: theme.textTheme.titleMedium,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey,

                      )
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey,

                      )
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey,
                      )
                  ),

                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 8),
              child: TextFormField(
                cursorColor: Colors.greenAccent.shade400,
                maxLines: 6,
                controller: _descriptionController,
                validator: (String? value){
                  if(value!.isEmpty){
                    return AppLocalizations.of(context)!.pleaseEnterDescription;
                  }
                  return null;
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: theme.inputDecorationTheme.fillColor,
                  prefixIcon: Icon(Icons.description,color: theme.iconTheme.color,),
                  labelText: AppLocalizations.of(context)!.description,
                  labelStyle: theme.textTheme.titleMedium,
                  border: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey
                      )
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey,
                      )
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: theme.inputDecorationTheme.border?.borderSide.color ?? Colors.grey,
                      )
                  ),

                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: (){
                  if(_formKey.currentState!.validate()) {
                    Provider.of<ProviderState>(context, listen: false).editNote(
                        NoteModel(
                            id: widget.id!,
                            title: _titleController.text,
                            description: _descriptionController.text,
                            createdDate: DateTime.now()
                        )
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          showCloseIcon: true,
                          closeIconColor: Colors.white,
                          behavior: SnackBarBehavior.fixed,
                          content: Text(AppLocalizations.of(context)!.noteUpdatedSuccessfully,
                            style: TextStyle(color: Colors.white),),
                          backgroundColor: Colors.greenAccent.shade400,
                        )
                    );
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent.shade400,
                    minimumSize: Size(double.infinity, 55)
                ),
                child: Text(AppLocalizations.of(context)!.updateNote,style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20),),
              ),
            )


          ],
        ),
      ),
    );
  }
}
