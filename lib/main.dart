


import 'package:dictionary/localizations_provider.dart';
import 'package:dictionary/provider_state.dart';
import 'package:dictionary/theme_change.dart';
import 'package:dictionary/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:provider/provider.dart';


import 'auth_gate.dart';
import 'home.dart';

main(){
  runApp(
      MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_)=>ProviderState()),
            ChangeNotifierProvider(create: (_)=>ThemeProvider()),
            ChangeNotifierProvider(create: (_)=>LocalizationProvider())
          ],
        child: const MyApp(),
      )
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {


  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocalizationProvider>(context);
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return MaterialApp(
          locale: localeProvider.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('bn')
          ],
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,
          home: AuthGate(
            isDark: themeProvider.themeMode == ThemeMode.dark,
            onToggle: themeProvider.toggleTheme,
          ),
        );
      },
    );
  }

}
