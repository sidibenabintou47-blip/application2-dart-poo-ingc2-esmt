import 'package:flutter/material.dart';

class Page404 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 106, 2, 2),
        title: const Text("Page 404"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            color: Colors.red.shade900,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Text(
                "Page non trouvée", 
                style: TextStyle(
                 fontWeight: FontWeight.bold, 
                 color: Colors.white,
                 fontSize: 30,
                )
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    "/page_accueil",
                    (predicate) => false,
                  );
                },
                child: Text("Retourner à l'accueil"),
              ),
            ],  
          ),
        ),
      ),
    );
  }
}
