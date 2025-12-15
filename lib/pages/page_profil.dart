import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              height: 80,
              child: DrawerHeader(
                decoration: const BoxDecoration(color: Colors.green),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/logo.jpg"),
                    const Text(
                      "Menu",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Divider(color: Colors.white),
            ListTile(
              tileColor: Colors.amber,
              title: Text('Acceuil', style: TextStyle(color: Colors.blue)),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                // Action à effectuer lorsque l'icône est pressée
                Navigator.pushNamed(context, '/acceuil');
              },
            ),
          //  Divider(color: Colors.white),
          SizedBox(height: 20),
            ListTile(
              tileColor: Colors.amber,
              title: Text('Paramètres', style: TextStyle(color: Colors.blue)),
              trailing: Icon(Icons.chevron_right),
              onTap: () {
                // Action à effectuer lorsque l'icône est pressée
                Navigator.pushNamed(context, "/parametres");
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: const Text("Profil")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text("Page Profil!")],
        ),
      ),
    );
  }
}
