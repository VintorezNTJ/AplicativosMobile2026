import 'package:flutter/material.dart';

void main() {
  runApp(Pagina());
}

class Pagina extends StatelessWidget {
  const Pagina({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.blue, title: Text("Página")),
        body: Center(
          child: Column(
            children: [
              Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/e/e6/Cyberpunk_2077_logo.svg/3840px-Cyberpunk_2077_logo.svg.png?utm_source=commons.wikimedia.org&utm_campaign=index&utm_content=thumbnail',
               width: 300, height: 300),
              SizedBox(height: 20),
              Text("O que é Flutter?", style: TextStyle(fontSize: 20)),

              Text("Flutter é um kit de desenvolvimento de software (SDK) de código aberto criado pelo Google. Ele é usado para desenvolver aplicativos móveis, web e desktop a partir de uma única base de código. O Flutter utiliza a linguagem de programação Dart e oferece uma ampla variedade de widgets personalizáveis, permitindo que os desenvolvedores criem interfaces de usuário atraentes e responsivas. Com o Flutter, é possível criar aplicativos nativos para iOS e Android com desempenho nativo, além de aplicativos para web e desktop."),
            
                //criando lista
              ListTile(leading: Icon(Icons.arrow_circle_right),
               title: Text("Statefull: com estado dinamico, a tela muda, ex: placar, pontos")),
              ListTile(leading: Icon(Icons.arrow_circle_right_outlined),
              title: Text("Stateless: Imútavel, tela sempre é a mesma")),
              ElevatedButton(onPressed: (){}, child: Text("Clique aqui")),
            ],
          ),
        ),
      ),
    );
  }
}
