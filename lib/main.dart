import 'package:flutter/material.dart';
import 'package:tp_devmobile/pages/page_404.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_compteur.dart';
import 'package:tp_devmobile/pages/page_parametres.dart';
import 'package:tp_devmobile/pages/page_profil.dart';

void main() {
  runApp(const MonApplicationDeTest());
}

class MonApplicationDeTest extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "INGC2 - TP DevMobile",
      home: PageAccueil(),
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => Page404());
      },
      routes: {
        "/page_accueil": (context) => PageAccueil(),
        "/page_profil": (context) => PageProfil(),
        "/page_parametres": (context) => PageParametres(),
        "/page_compteur": (context) => PageCompteur(),
      },
    );
  }
}
