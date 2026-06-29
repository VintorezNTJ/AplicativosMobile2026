import 'package:flutter/material.dart';

//Pagina de perfil
class Perfil extends StatelessWidget {
  const Perfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Perfil"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      //centralizar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage("https://avatars.githubusercontent.com/u/105644583?v=4"),
            ),
            SizedBox(height: 30),
            Text("Rafael", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            Text("Desenvolvedor Flutter", style: TextStyle(fontSize: 20, color: Colors.grey)),
            SizedBox(height: 5,),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Text("Apaixonado por tecnologia, onde muitos veem problemas, a tecnologia enxerga possibilidades",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.4),
                
                
                ),
                ),
            ),

                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15),),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.email, color: Colors.blue),
                        title: Text("Email"),
                        subtitle: Text("rafael@example.com"),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );  
  }
}
    