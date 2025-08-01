import 'package:dp/model/game.dart';
import 'package:dp/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:share_plus/share_plus.dart';

class GameDetailsScreen extends StatefulWidget {
  final Game game;

  final String languageCode;

  const GameDetailsScreen(
      {super.key, required this.game, required this.languageCode});

  @override
  State<GameDetailsScreen> createState() => _GameDetailsScreenState();
}

class _GameDetailsScreenState extends State<GameDetailsScreen> {
  late FlutterTts flutterTts;
  bool _isSpeaking = false;

  @override
  void initState() {
    super.initState();
    flutterTts = FlutterTts();
    _initTts();
  }

  void _initTts() async {
    await flutterTts.setLanguage(widget.languageCode);
    await flutterTts.setSpeechRate(
        0.5); // Ajustez la vitesse de la parole ici (0.5 est une bonne valeur)

    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    });

    flutterTts.setCancelHandler(() {
      if (mounted) {
        setState(() {
          _isSpeaking = false;
        });
      }
    });
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  void _toggleTts() async {
    if (_isSpeaking) {
      await flutterTts.stop();
    } else {
      String textToSpeak =
          widget.game.getLocalizedDescription(widget.languageCode);
      await flutterTts.speak(textToSpeak);
    }
    setState(() {
      _isSpeaking = !_isSpeaking;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, String> localizedTexts = {
      'shareMessage': widget.languageCode == 'en'
          ? 'Check out this game: '
          : 'Découvrez ce jeu : ',
    };

    return Scaffold(
      backgroundColor: backgrnd,
      appBar: AppBar(
        title: Text(
          widget.game.getLocalizedTitle(widget.languageCode),
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              widget.game.imagePath,
              fit: BoxFit.cover,
              height: 250,
              width: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.game.getLocalizedTitle(widget.languageCode),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.game.getLocalizedSubtitle(widget.languageCode),
                    style: const TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.game.getLocalizedDescription(widget.languageCode),
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        iconSize: 48.0,
                        onPressed: _toggleTts,
                        icon: Icon(
                          _isSpeaking ? Icons.stop_circle : Icons.play_circle,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.share,
                          size: 33,
                          color: Colors.green,
                        ),
                        onPressed: () {
                          Share.share(
                            '${localizedTexts['shareMessage']}${widget.game.getLocalizedTitle(widget.languageCode)}\n${widget.game.getLocalizedSubtitle(widget.languageCode)}\n${widget.game.imagePath}',
                            subject: widget.game
                                .getLocalizedTitle(widget.languageCode),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
