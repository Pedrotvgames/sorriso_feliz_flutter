// Em lib/scratch_game_screen.dart


// O GAME AINDA NÂO ESTA COMPLETO, ELE AINDA PRECISA SER FINALIZADO
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ScratchGameScreen extends StatefulWidget {
  const ScratchGameScreen({super.key});

  @override
  State<ScratchGameScreen> createState() => _ScratchGameScreenState();
}

class _ScratchGameScreenState extends State<ScratchGameScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..loadFlutterAsset('assets/games/consultorio4.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: WebViewWidget(controller: _controller),
    );
  }
}