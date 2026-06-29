import 'package:flutter/material.dart';

import 'visão/telainicial.dart';

void main() {
  runApp(const GaleriaSelecaoApp());
}

class GaleriaSelecaoApp extends StatelessWidget {
  const GaleriaSelecaoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Álbum de Seleção',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const TelaInicial(),
    );
  }
}
