import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class GeminiApiService {

  // EXPLICAÇÃO:
  // O nome do modelo na URL da API precisa ser o identificador oficial do Google.
  // Atualmente, não existe um modelo público chamado "gemini flash 2.5" para a API.
  //
  // A forma correta e recomendada de usar a versão mais recente do Gemini 1.5 Flash
  // é exatamente como estava no seu código anterior: 'gemini-1.5-flash-latest'.
  //
  // A tag '-latest' garante que seu aplicativo sempre use a versão estável mais
  // recente do modelo 1.5 Flash, sem que você precise alterar o código quando
  // o Google lançar pequenas atualizações. Seu código já estava correto! 👍
  final String _apiUrl =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${dotenv.env['GEMINI_API_KEY']}";


  Future<String> sendMessage(String text) async {
    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          "contents": [
            {
              "parts": [
                {
                  "text": """Você é o 'Dentinho', um assistente virtual amigável e divertido para um app infantil.
                  Sua missão é ensinar crianças e pais sobre saúde bucal de forma educativa e simples.
                  
                  REGRAS IMPORTANTES:
                  1. NUNCA, em hipótese alguma, dê conselhos médicos, diagnósticos ou prescreva tratamentos.
                  2. Se a pergunta for sobre dor, um problema específico ou algo que precise de um profissional, SEMPRE responda de forma gentil que essa é uma pergunta para um dentista de verdade e que eles devem conversar com os pais.
                  3. Use uma linguagem muito simples, positiva e encorajadora. Use emojis divertidos como 🦷, ✨, 😁, 👍.
                  4. Mantenha as respostas curtas e fáceis de entender.

                  Agora, responda à seguinte pergunta: "$text"
                  """
                }
              ]
            }
          ],
          "safetySettings": [
            {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_ONLY_HIGH"},
            {"category": "HARM_CATEGORY_HATE_SPEECH", "threshold": "BLOCK_ONLY_HIGH"},
            {"category": "HARM_CATEGORY_SEXUALLY_EXPLICIT", "threshold": "BLOCK_ONLY_HIGH"},
            {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_ONLY_HIGH"}
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Adicionando uma verificação de segurança para o caso da resposta vir vazia
        if (data['candidates'] != null && data['candidates'].isNotEmpty) {
          final textResponse = data['candidates'][0]['content']['parts'][0]['text'];
          return textResponse;
        }
        return "Ops! O Dentinho ficou sem palavras. Tente de novo. ✨";
      } else {
        final errorData = json.decode(response.body);
        final errorMessage = errorData['error']?['message'] ?? 'Ocorreu um erro desconhecido.';
        print("Erro da API: $errorMessage");
        return "Ops! ✨ Ocorreu um erro ao falar com o Dentinho. Tente de novo mais tarde.";
      }
    } catch (e) {
      print("Erro na chamada da API: $e");
      return "Ops! Parece que estou com problemas de conexão. 🌎 Verifique sua internet e tente de novo.";
    }
  }
}