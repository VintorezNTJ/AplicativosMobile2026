import 'package:flutter/material.dart';
import 'package:stateless/config.dart';
import 'package:stateless/pagina.dart';
import 'package:stateless/perfil.dart';

void main() {
  runApp(const Principal());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const Principal();
  }
}

class Principal extends StatelessWidget {
  const Principal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: const Aplicativo(),
    );
  }
}

class Aplicativo extends StatelessWidget {
  const Aplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Ã© top! "),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 200,
              padding: const EdgeInsets.only(top: 75),
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 52, 52, 91),
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
            const Text("OlÃ¡ mundo!", style: TextStyle(fontSize: 30)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.star, size: 50, color: Colors.yellow),
                Icon(Icons.person, size: 50, color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Escola"),
          BottomNavigationBarItem(icon: Icon(Icons.add_a_photo), label: "Fotos"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Buscar"),
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.deepPurple,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              child: Text(
                "App Atom",
                style: TextStyle(color: Colors.white, fontSize: 50),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.account_circle),
              title: const Text("Perfil"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Perfil()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("PÃ¡gina inicial"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Pagina()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("ConfiguraÃ§Ãµes"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Configuracoes()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
