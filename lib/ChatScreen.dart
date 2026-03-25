import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services/gemini_api_service.dart';

// Um modelo para facilitar o gerenciamento das mensagens
class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final GeminiApiService _apiService = GeminiApiService();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;

  // PASSO 1: Declarar um ScrollController
  // Este será o nosso "controle remoto" para a lista de mensagens.
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _messages.add(ChatMessage(text: "Olá! Eu sou o Dentinho. 😁 O que você quer saber sobre seus dentes hoje? 🦷", isUser: false));
  }

  // PASSO 4: Lidar com o ciclo de vida do controller para evitar vazamentos de memória.
  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    // Usamos um pequeno atraso para garantir que a ListView já foi atualizada
    // com o novo item antes de tentarmos rolar a tela.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent, // Posição máxima = final da lista
          duration: const Duration(milliseconds: 300), // Duração da animação
          curve: Curves.easeOut, // Tipo de animação
        );
      }
    });
  }

  void _sendMessage() async {
    if (_controller.text.isEmpty) return;

    final userMessage = ChatMessage(text: _controller.text, isUser: true);
    setState(() {
      _messages.add(userMessage);
      _isLoading = true;
    });

    _scrollToBottom(); // PASSO 3: Rola para baixo após a mensagem do usuário

    final textToSend = _controller.text;
    _controller.clear();

    final aiResponse = await _apiService.sendMessage(textToSend);
    final aiMessage = ChatMessage(text: aiResponse, isUser: false);

    setState(() {
      _messages.add(aiMessage);
      _isLoading = false;
    });

    _scrollToBottom(); // PASSO 3: Rola para baixo após a resposta da IA
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chat com o Dentinho 🦷", style: GoogleFonts.bubblegumSans(fontSize: 24, color: Colors.white)),
        backgroundColor: Colors.lightBlue[400],
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              // PASSO 2: Associar o nosso controller à ListView.
              controller: _scrollController,
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _ChatBubble(message: message);
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [CircularProgressIndicator(), SizedBox(width: 10), Text("Dentinho está digitando...")]),
            ),
          _buildTextComposer(),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Pergunte algo...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (value) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: Colors.lightBlue[400],
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _isLoading ? null : _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}

// Widget para criar os balões de chat (sem alterações)
class _ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
              decoration: BoxDecoration(
                color: message.isUser ? Colors.blue[300] : Colors.grey[200],
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                  bottomLeft: message.isUser ? Radius.circular(20) : Radius.circular(0),
                  bottomRight: message.isUser ? Radius.circular(0) : Radius.circular(20),
                ),
              ),
              child: Text(
                message.text,
                style: TextStyle(color: message.isUser ? Colors.white : Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}