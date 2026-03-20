import 'dart:math';

import 'package:flutter/material.dart';

class Sega {
  final String nome;
  final String geracao;
  final int ano;
  final String fabricante;
  final String imagePath;

  Sega({
    required this.nome,
    required this.geracao,
    required this.ano,
    required this.fabricante,
    required this.imagePath,
  });
}

void main() {
  runApp(const SegaApp());
}

class SegaApp extends StatelessWidget {
  const SegaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Sega App",
      debugShowCheckedModeBanner: false,
      home: const SegaAppScreen(),
    );
  }
}

class SegaAppScreen extends StatefulWidget {
  const SegaAppScreen({super.key});

  @override
  State<SegaAppScreen> createState() => _SegaAppScreenState();
}

class _SegaAppScreenState extends State<SegaAppScreen> {
  final List<Sega> consoles = [
    Sega(
      nome: "SG-1000",
      geracao: "Geração 3",
      ano: 1983,
      fabricante: "Sega",
      imagePath: "assets/images/sega_sg1000.png",
    ),
    Sega(
      nome: "Master System",
      geracao: "Geração 3",
      ano: 1985,
      fabricante: "Sega",
      imagePath: "assets/images/sega_master_system.png",
    ),
    Sega(
      nome: "Genesis",
      geracao: "Geração 4",
      ano: 1988,
      fabricante: "Sega",
      imagePath: "assets/images/sega_mega_drive.jpg",
    ),
    Sega(
      nome: "Saturn",
      geracao: "Geração 5",
      ano: 1994,
      fabricante: "Sega",
      imagePath: "assets/images/sega_saturn.png",
    ),
    Sega(
      nome: "Dreamcast",
      geracao: "Geração 6",
      ano: 1998,
      fabricante: "Sega",
      imagePath: "assets/images/sega_dreamcast.png",
    ),
  ];

  Sega consoleSelected = Sega(
    nome: "Dreamcast",
    geracao: "Geração 6",
    ano: 1998,
    fabricante: "Sega",
    imagePath: "assets/images/sega_dreamcast.png",
  );

  void _trocarConsole() {
    setState(() {
      var indice = Random().nextInt(consoles.length);
      consoleSelected = consoles[indice];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0057B8),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.white,
          child: Column(
            children: [
              const SegaLogo(),
              SizedBox(height: 10),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blueGrey
                  ),
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(consoleSelected.imagePath, height: 200,),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(consoleSelected.nome, style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold
                              ),),
                              Text(consoleSelected.geracao),
                              Text(consoleSelected.ano.toString()),
                              Text(consoleSelected.fabricante),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                  backgroundColor: Color(0xFF0057B8),
                  foregroundColor: Colors.white
                ),
                onPressed: _trocarConsole,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/ic_next.png",
                      height: 15,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 12),
                    Text("Próximo console", style: const TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SegaLogo extends StatelessWidget {
  const SegaLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "SEGA",
        style: TextStyle(
          fontSize: 96,
          fontFamily: "Sega",
          fontWeight: FontWeight.bold,
          color: Color(0xFF0057B8),
        ),
      ),
    );
  }
}
