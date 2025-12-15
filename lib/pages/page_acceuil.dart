import 'package:flutter/material.dart';

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              height: 50,
              child: DrawerHeader(
                decoration: BoxDecoration(color: Colors.blueAccent),
                child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset("assets/images/logo.jpg")
                ],
              )
            ) ),
ListTile(
  tileColor: Colors.amber,
  trailing: Icon(Icons.chevron_left),
  title: Text("Profil"),
  onTap: (){
    Navigator.pushNamedAndRemoveUntil(context, "/profil", (predicate) => false
   // Navigator.pushNamedAndRemoveUntil(context, "/profil", (predicate) => predicate.settings.name == "/profil",
    );
  },
),
SizedBox(
  height: 20,
),
ListTile(
  tileColor: Colors.amber,
  trailing: Icon(Icons.chevron_left),
  title: Text("Parametres"),
  onTap: (){
    Navigator.pushNamedAndRemoveUntil(context, "/parametres", (predicate) => false
   // Navigator.pushNamedAndRemoveUntil(context, "/profil", (predicate) => predicate.settings.name == "/profil",
    );
  },
)
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 1, 82, 4),
        foregroundColor: Colors.white,
        title: const Text("App INGC ESMT"),
        centerTitle: true,
       // leading: Icon( Icons.person),
        leading: IconButton(
          icon: const Icon(Icons.person),
          tooltip: 'Profil',
          onPressed: () {
            // Action à effectuer lorsque l'icône est pressée
            //navigation vers la page profil
            
            Navigator.pushNamed(context, '/profil');
          },
        ),
       /* actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {
              // Action à effectuer lorsque l'icône est pressée
            },
          ), 
          IconButton(
             icon: const Icon(Icons.settings),
             tooltip: 'Paramètres',
             onPressed: () {
               // Action à effectuer lorsque l'icône est pressée
             },
          ),
        ],*/
      ),
      body:  Center(
     child: Container(
       margin: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(20)) ,
        border: Border.all(color: Colors.green, width: 4)),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
        
       child: Column( 
        spacing: 20, 
        mainAxisAlignment: MainAxisAlignment.center, 
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.max,
        children: [
          Container(
            margin: EdgeInsets.all(10),
            child: Card(
              elevation: 10,
              child: Image.asset("assets/images/logo.jpg")),
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.red
          ),
                    Container(
                      margin: EdgeInsets.all(20),
                      child: ClipRRect(child: Image.asset("assets/images/logo.jpg"))),

           Container(
            width: 200,
            height: 200,
            color: Colors.purple
          ),
       Text("Bienvenue!!"),
       Text("Ceci est la page d'acceuil"),
                 Container(
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.red, width: 3),
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Image.asset("assets/images/logo.jpg")),

          ] ,
        ),
        )
     ),
      )
    );
  }
}