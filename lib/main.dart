import 'package:app4_mvvm_ingc_esmt/app-state.dart';
import 'package:app4_mvvm_ingc_esmt/utils/routeur.dart';
import 'package:app4_mvvm_ingc_esmt/utils/theme-perso.dart';
import 'package:app4_mvvm_ingc_esmt/views/page-accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main () {
  AppState appState = AppState();
  runApp(
    ChangeNotifierProvider(

      //Create: (context) => AppState(),
      create: (context) => appState,
    child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});


  @override
  Widget build(BuildContext context) {
    print("Construction de la page D'accueil");

    context.watch<AppState>(); // S'abonne "MonApplication" à AppState

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitial,
      routes: Routeur.routes,
      onUnknownRoute: (settings) => 
        MaterialPageRoute(builder: (context) => const PageAccueil()),

      locale: const Locale('fr', 'FR'),
      supportedLocales: const [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate
      ],

      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      // Sélection du thème 
      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}