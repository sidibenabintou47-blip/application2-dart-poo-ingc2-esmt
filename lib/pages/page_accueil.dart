import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {
              //Toutes les actions du bouton
              debugPrint("Navigation vers la page de profil");
            },
            icon: Icon(Icons.person, color: Colors.white),
            tooltip: "voir la page de profil",
          ),
          IconButton(
            onPressed: () {
              debugPrint("Navigation vers la page paramètres");
              Navigator.pushNamed(context, "/page_parametres");
            },
            icon: Icon(Icons.settings, color: Colors.white),
            tooltip: "Page paramètres",
            ), IconButton(
              tooltip: "Acceder a la Page compteur",
              onPressed: () {
                debugPrint("Navigation vers la page compteur");
                Navigator.pushNamed(context, "/page_compteur");
              },
              icon: Icon(Icons.countertops),
            ),
          ],
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text("Accueil"),
      ), //AppBar
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Bienvenue sur l'application !"),
              Container(
                width: 200,
                height: 200,
                color: Colors.blue,
              ), //container
              Text("Cette application est fonctionnelle"),
              Container(
                width: 200,
                height: 800,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.green.shade900,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ),
      ), // column // center
    ); //scaffold
  }
}
