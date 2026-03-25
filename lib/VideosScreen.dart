import 'package:flutter/material.dart';
import 'VideoPlayerScreen.dart';


class VideosScreen extends StatelessWidget {
  final List<Map<String, String>> videos = const [
    {
      'title': 'Como escovar os dentes ',
      'videoId': 'MAjAelZ4aHw',
    },
    {
      'title': 'O que acontece no dentista?',
      'videoId': 'FzJPP3NsjRk',
    },
    {
      'title': 'A importância do fio dental',
      'videoId': 'vsJUVTWbLCk',
    },
  ];

  const VideosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vídeos Educativos'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VideoPlayerScreen(
                      title: video['title']!,
                      videoId: video['videoId']!,
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.ondemand_video,
                      color: Colors.teal,
                      size: 40,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        video['title']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

