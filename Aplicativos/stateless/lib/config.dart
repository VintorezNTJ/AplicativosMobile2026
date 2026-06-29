import 'package:flutter/material.dart';

class Configuracoes extends StatefulWidget {
  const Configuracoes({super.key});

  @override
  State<Configuracoes> createState() => PaginaConfiguracoes();
}


class PaginaConfiguracoes extends State<Configuracoes> {
  bool modoEscuro = false;
  bool notificacoes = true;
  bool localizacao = false;
  double volume = 50;
  double tamanhoFonte = 16;
  String idiomaSelecionado = "Português";

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        title: Text("Configurações"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            "Preferências",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              value: modoEscuro,
              secondary: Icon(Icons.dark_mode),
              title: Text("Modo Escuro"),
              subtitle: Text("Ativar Desativar o modo escuro"),
              onChanged: (valor) {
                setState(() {
                  modoEscuro = valor;
                });
              },
            ),
          ),
          Text(
            "Ajustes",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          Card(
            child: SwitchListTile(
              value: localizacao,
              secondary: Icon(Icons.location_on),
              title: Text("Localização"),
              subtitle: Text("Permitir acesso à localização"),
              onChanged: (valor) {setState(() {localizacao = valor;});
              },
                
            ),  
          ),    
        ],
      ),
    );
  }
}
