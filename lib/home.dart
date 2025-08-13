

import 'package:dictionary/add_notes.dart';
import 'package:dictionary/localizations_provider.dart';
import 'package:dictionary/provider_state.dart';
import 'package:dictionary/search_history.dart';
import 'package:dictionary/search_notes.dart';
import 'package:dictionary/theme_provider.dart';
import 'package:dictionary/update_notes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';


class Home extends StatefulWidget {
  final Function(bool) onToggle;
  const Home({super.key,required this.onToggle});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState() {
   Future.microtask((){
     if(mounted) {
       Provider.of<ProviderState>(context, listen: false).fetchNotes();
     }
   });
    super.initState();
  }

  void warning(){
    showDialog(
        context: context,
        builder: (ctx){
          return AlertDialog(
            backgroundColor: Theme.of(context).dialogTheme.backgroundColor,
            title: Text(AppLocalizations.of(context)!.wait,style: Theme.of(context).textTheme.titleLarge,),
            content: Text(AppLocalizations.of(context)!.areYouSureYouWantToExitTheApp,style: Theme.of(context).textTheme.titleMedium,),
            actions: [
              TextButton(
                  onPressed: (){
                    SystemNavigator.pop();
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
    final provider = Provider.of<LocalizationProvider>(context);
    final isDark = Provider.of<ThemeProvider>(context).themeMode == ThemeMode.dark;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
       title: Text(AppLocalizations.of(context)!.offlineNote,style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500)),
       backgroundColor: Colors.greenAccent.shade400,
       actions: [

         Padding(
           padding: const EdgeInsets.only(right: 10),
           child: IconButton(
               onPressed: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchNote()));
               }, icon: Icon(Icons.search,size: 30,color: Colors.black)
           ),
         )
       ],
     ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          if (context.watch<ProviderState>().noteList.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(AppLocalizations.of(context)!.allNotes, style: theme.textTheme.displaySmall),
            ),
          Expanded(
              child: Consumer<ProviderState>(
                  builder: (context, dbConnection, _){
                    return dbConnection.noteList.isEmpty?
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(AppLocalizations.of(context)!.noNotesToShowTryAddingOne,style: theme.textTheme.titleLarge,textAlign: TextAlign.center,),
                      ),
                    ): ListView.builder(
                        itemCount: dbConnection.noteList.length,
                        itemBuilder: (context,index){
                          var data = dbConnection.noteList[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            child: Card(
                              color: theme.cardColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              child: ExpansionTile(
                                backgroundColor: Colors.transparent,
                                collapsedBackgroundColor: Colors.transparent,
                                collapsedIconColor: theme.iconTheme.color,
                                iconColor: theme.iconTheme.color,
                                tilePadding: EdgeInsets.all(15),
                                collapsedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                leading: CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Colors.greenAccent.shade400,
                                  child: Text(
                                    '${index + 1}',
                                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
                                  ),
                                ),
                                title: Text(
                                  data.title,
                                  style: TextStyle(color: Colors.greenAccent.shade400, fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20, right: 15, bottom: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(data.description, style: theme.textTheme.titleMedium),
                                        const SizedBox(height: 20),
                                        Text(
                                          data.createdDate != null
                                              ? DateFormat('M/d/y, h:mm a').format(data.createdDate!)
                                              : 'No date',
                                          style: theme.textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            IconButton(
                                              tooltip: AppLocalizations.of(context)!.edit,
                                              icon: Icon(Icons.edit, color: Colors.greenAccent.shade400),
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => UpdateNotes(
                                                      id: data.id!,
                                                      title: data.title,
                                                      description: data.description,
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                            IconButton(
                                              tooltip: AppLocalizations.of(context)!.delete,
                                              icon: Icon(Icons.delete, color: Colors.redAccent),
                                              onPressed: () {
                                                dbConnection.deleteNote(data.id!);
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )

                          );
                        }
                    );
                  }
              )
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNotes()));
          },
        backgroundColor: Colors.greenAccent.shade400,
        shape: CircleBorder(),
        child: Icon(Icons.add,color: Colors.black,),
      ),
      drawer: Drawer(
       backgroundColor: theme.drawerTheme.backgroundColor,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Card(
                color: theme.cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  tileColor: Colors.transparent,
                  leading: Icon(Icons.color_lens_outlined,color: theme.iconTheme.color,),
                  title: Text(AppLocalizations.of(context)!.changeTheme,style: theme.textTheme.titleLarge,),
                  trailing:  SizedBox(
                    width: 100,
                    child: Padding(
                      padding: const EdgeInsets.only(right:10),
                      child: SizedBox(
                        width: 100,
                        child: FlutterSwitch(
                            width: 60.0,
                            height: 30.0,
                            toggleSize: 25.0,
                            value: isDark,
                            borderRadius: 20.0,
                            activeColor: Colors.black,
                            inactiveColor: Colors.grey.shade300,
                            activeIcon: Icon(Icons.nightlight, color: Colors.black),
                            inactiveIcon: Icon(Icons.sunny, color: Colors.orange.shade700),
                            activeToggleColor: Colors.white,
                            inactiveToggleColor: Colors.white,
                            onToggle: widget.onToggle
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Card(
                color: theme.cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchHistory()));
                  },
                  tileColor: Colors.transparent,
                  leading: Icon(Icons.history,color: theme.iconTheme.color,),
                  title: Text(AppLocalizations.of(context)!.changeLanguage,style: theme.textTheme.titleLarge,),
                  trailing: DropdownButton(
                      hint: Text(AppLocalizations.of(context)!.language,style: theme.textTheme.titleMedium,),
                      dropdownColor: isDark? Color(0xFF333334) : Colors.grey.shade200,
                      value: provider.locale,
                      onChanged: (Locale? locale){
                        if(locale!=null){
                          provider.setLocale(locale);
                        }
                      },
                      items: [
                        DropdownMenuItem(
                            value: Locale('en'),
                            child: Text('English')
                        ),
                        DropdownMenuItem(
                            value: Locale('bn'),
                            child: Text('বাংলা')
                        ),
                      ],
                  )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Card(
                color: theme.cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchHistory()));
                  },
                  tileColor: Colors.transparent,
                  leading: Icon(Icons.history,color: theme.iconTheme.color,),
                  title: Text(AppLocalizations.of(context)!.history,style: theme.textTheme.titleLarge,),
                  trailing: Icon(Icons.arrow_right,color: theme.iconTheme.color,),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
              child: Card(
                color: theme.cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: ListTile(
                  onTap: (){
                    warning();
                  },
                  tileColor: Colors.transparent,
                  leading: Icon(Icons.power_settings_new_outlined,color: theme.iconTheme.color,),
                  title: Text(AppLocalizations.of(context)!.exitApp,style: theme.textTheme.titleLarge,),
                  trailing: Icon(Icons.arrow_right,color: theme.iconTheme.color,),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
