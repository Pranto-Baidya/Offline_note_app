import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SearchHistory extends StatefulWidget {
  const SearchHistory({super.key});

  @override
  State<SearchHistory> createState() => _SearchHistoryState();
}

class _SearchHistoryState extends State<SearchHistory> {

  List<String> history = [];

  @override
  void initState() {
    loadHistory();
    super.initState();
  }

  void loadHistory()async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> texts = preferences.getStringList('save') ?? [];
    setState(() {
      history = texts;
    });
  }

  void clearAllHistory()async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove('save');
    setState(() {
      history = [];
    });
  }

  void deleteSpecificHistory(int index)async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> remove = preferences.getStringList('save') ?? [];
    remove.removeAt(index);
    await preferences.setStringList('save', remove);
    setState(() {
      history = remove;
    });
  }
  
  void warning(){
    showDialog(
        context: context, 
        builder: (ctx){
          return AlertDialog(
            backgroundColor: Theme.of(context).dialogTheme.backgroundColor,
            title: Text(AppLocalizations.of(context)!.wait,style: Theme.of(context).textTheme.titleLarge,),
            content: Text(AppLocalizations.of(context)!.areYouSureYouWantToClearAllTheHistory,style: Theme.of(context).textTheme.titleMedium,),
            actions: [
              TextButton(
                  onPressed: (){
                    clearAllHistory();
                    Navigator.pop(context);
                  }, child: Text(AppLocalizations.of(context)!.yes,style: Theme.of(context).textTheme.titleMedium,)
              ),
              TextButton(
                  onPressed: (){
                    Navigator.pop(context);
                  }, child: Text(AppLocalizations.of(context)!.no,style: Theme.of(context).textTheme.titleMedium,)
              ),
            ],
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
     appBar: AppBar(
       iconTheme: IconThemeData(color: Colors.black),
       title: Text(AppLocalizations.of(context)!.searchHistory,style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500)),
       backgroundColor: Colors.greenAccent.shade400,
       actions: [
         Padding(
           padding: const EdgeInsets.only(right: 10),
           child: IconButton(
               onPressed: (){
                  warning();
               },
               icon: Icon(Icons.delete,color: Colors.black,size: 30,)
           ),
         )
       ],
     ),
      body:  history.isEmpty?Center(child: Text(AppLocalizations.of(context)!.noHistoryToShow,style: theme.textTheme.titleLarge,),)
          :ListView.builder(
         itemCount: history.length,
          itemBuilder: (context,index){
            var data = history[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Card(
                color: theme.cardColor,
                elevation: 0,
                child: ListTile(
                  tileColor: Colors.transparent,
                  contentPadding: EdgeInsets.all(15),
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.greenAccent.shade400,
                    child: Text('${index+1}',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 14),),
                  ),
                  title: Text('${AppLocalizations.of(context)!.youSearchedFor} $data',style: theme.textTheme.titleMedium,),
                  trailing: IconButton(
                      onPressed: (){
                        deleteSpecificHistory(index);
                      },
                      icon: Icon(Icons.delete,color: Colors.red,)
                  ),
                )
              ),
            );
          }
      ),
    );
  }
}
