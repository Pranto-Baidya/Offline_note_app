
import 'package:dictionary/provider_state.dart';
import 'package:dictionary/update_notes.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SearchNote extends StatefulWidget {
  const SearchNote({super.key});

  @override
  State<SearchNote> createState() => _SearchNoteState();
}

class _SearchNoteState extends State<SearchNote> {

  final TextEditingController _searchController = TextEditingController();

  bool hasSearched = false;

  void saveSearchedTexts(String query)async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    List<String> searchQuery = preferences.getStringList('save') ?? [];
    searchQuery.add(query);
    await preferences.setStringList('save', searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.searchNotes,style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.w500)),
        centerTitle: true,
        backgroundColor: Colors.greenAccent.shade400,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: _searchController,
              onSubmitted: (query)async{
                if (query.isNotEmpty) {
                 Provider.of<ProviderState>(context,listen: false).getSearchedNotes(query);
                 saveSearchedTexts(query);
                 setState(() {
                   hasSearched = true;
                 });
                 _searchController.clear();
                }

              },
              decoration: InputDecoration(
                filled: true,
                fillColor: theme.inputDecorationTheme.fillColor,
                hintText: AppLocalizations.of(context)!.searchForSavedNotes,
                hintStyle: theme.textTheme.bodyLarge,
                prefixIcon: Icon(Icons.search,color: theme.iconTheme.color,),
              ),
            ),
          ),
          Expanded(
              child: Consumer<ProviderState>(
                  builder: (context,dbConnection,_) {
                    return !hasSearched? SizedBox()
                        :dbConnection.searchNotes.isEmpty?
                    Center(
                      child: Text(AppLocalizations.of(context)!.noNotesFound,style: theme.textTheme.titleLarge,),
                    )
                        :ListView.builder(
                        itemCount: dbConnection.searchNotes.length,
                        itemBuilder: (context,index){
                          var data = dbConnection.searchNotes[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                            child: Card(
                              color: theme.cardColor,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              child: ExpansionTile(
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
    );
  }
}
