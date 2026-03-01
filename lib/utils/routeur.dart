import 'package:app4_mvvm_ingc_esmt/views/page-accueil.dart';
import 'package:app4_mvvm_ingc_esmt/views/page-compteur.dart';
import 'package:app4_mvvm_ingc_esmt/views/page-profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String routeInitial = '/page-accueil';

  static final Map<String, WidgetBuilder> routes = {
    '/page-accueil': (context) => const PageAccueil(),
    '/page-compteur': (context) => const PageCompeur(),
    '/page-profil': (context) => const PageProfil(),
  };
}