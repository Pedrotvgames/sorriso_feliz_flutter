import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Certifique-se de que o caminho para o import da ChatScreen está correto
import 'ChatScreen.dart'; // Exemplo de import
import 'scratch_game_screen.dart';
// Uma lista de cores divertidas para nossos botões
final List<Color> _buttonColors = [
  Colors.pink[300]!,
  Colors.blue[300]!,
  Colors.green[300]!,
  Colors.orange[300]!,
  Colors.purple[300]!, // Nova cor para o botão de Chat
];

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Um fundo suave para a tela inteira
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        // Uma cor mais alegre para a AppBar
        backgroundColor: Colors.lightBlue[400],
        elevation: 0, // Sem sombra para um visual mais "flat"
        title: Text(
          'Menu Principal',
          // Usando uma fonte mais divertida
          style: GoogleFonts.bubblegumSans(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Mais espaçamento
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 20, // Mais espaço entre os botões
          mainAxisSpacing: 20,  // Mais espaço entre os botões
          children: [
            _MenuButton(
              label: 'Vídeos Educativos',
              icon: Icons.play_circle_fill,
              color: _buttonColors[0],
              onTap: () {
                Navigator.pushNamed(context, '/videos');
              },
            ),
            _MenuButton(
              label: 'Jogos',
              icon: Icons.videogame_asset,
              color: _buttonColors[1],
              onTap: () {

                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ScratchGameScreen()),
                );
              },
            ),
            // NOVO BOTÃO PARA O CHAT
            _MenuButton(
              label: 'Chat Educativo',
              icon: Icons.smart_toy, // Um ícone de robô, perfeito para IA!
              color: _buttonColors[4], // Usando a nova cor roxa
              onTap: () {
                // Navegação para a ChatScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChatScreen()),
                );
              },
            ),
            _MenuButton(
              label: 'Área dos Pais',
              icon: Icons.family_restroom,
              color: _buttonColors[2],
              onTap: () {
                // Adicione a navegação para a área dos pais aqui
              },
            ),
            _MenuButton(
              label: 'Configurações',
              icon: Icons.settings,
              color: _buttonColors[3],
              onTap: () {
                // Adicione a navegação para as configurações aqui
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 6, // Uma sombra um pouco mais pronunciada
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), // Cantos mais arredondados
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(25), // Para o efeito de clique seguir as bordas
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ícone maior e com cor que contrasta
              Icon(icon, size: 60, color: Colors.white),
              SizedBox(height: 12),
              // Texto com a nova fonte
              Text(
                label,
                textAlign: TextAlign.center,
                style: GoogleFonts.bubblegumSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Não se esqueça de ter a sua ChatScreen em um arquivo separado
// ou definida neste mesmo arquivo para que a navegação funcione.
// Exemplo:
//
// class ChatScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Chat")),
//       body: Center(child: Text("Aqui será a tela de chat!")),
//     );
//   }
// }