import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  PageCompteur({super.key});

  // Variable pour stocker la valeur du compteur
  int _compteur = 0;

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  @override
  Widget build(BuildContext context) {
    debugPrint("Lancement de la méthode build");
    return Scaffold(
      appBar: AppBar(
        title: Text("page Compteur"),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Compteur",
                style: TextStyle(fontSize: 30),
                ),
                SizedBox(height: 20),
                Text(
                  "${widget._compteur}",
                  style: TextStyle(fontSize: 50),
              ),
            ],
          )
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: "Incrémenter le compteur",
        onPressed: () {
          debugPrint("Incrémentation du compteur");
          widget._compteur++;
          // Déclenchement de la reconstruction de l'interface utilisateur
          setState(() {});
          debugPrint("Valeur du compteur : ${widget._compteur}");
        },
        backgroundColor: Colors.red.shade900,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}