import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 1. Importa o pacote dotenv
import 'SplashScreen.dart';
import 'HomeScreen.dart';
import 'VideosScreen.dart';

// 2. Transforma a main em assíncrona para poder usar 'await'
Future<void> main() async {
  // 3. Carrega as variáveis de ambiente do arquivo .env ANTES de iniciar o app
  await dotenv.load(fileName: ".env");

  runApp(SorrisoFelizApp());
}

class SorrisoFelizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sorriso Feliz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Arial',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HomeScreen(),
        '/videos': (context) => VideosScreen(),
      },
    );
  }
}