// library_screen.dart
import 'package:dp/model/library_item.dart';
import 'package:dp/screens/audio.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart'; // Pour ouvrir les liens de téléchargement

class LibraryScreen extends StatefulWidget {
  final String languageCode;

  const LibraryScreen({super.key, required this.languageCode});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  late List<LibraryItem> _libraryItems;
  late Map<String, dynamic> _localizedStrings;

  // Liste complète de tous les éléments de la bibliothèque avec leurs données localisées
  // et les chemins audio associés.
  final List<LibraryItem> _allLibraryItems = [
    // Items disponibles en anglais et en français (3 éléments)
    LibraryItem(
      titles: {
        'en': 'War Thunder Mobile',
        'fr': 'War Thunder Mobile',
      },
      developer: 'GAIJIN NETWORK LTD',
      imagePath:
          'https://images.pexels.com/photos/442576/pexels-photo-442576.jpeg',
      descriptions: {
        'en':
            'War Thunder Mobile is a new combat game where you participate in battles on legendary vehicles. Take control of planes, tanks, and warships in epic battles.',
        'fr':
            'War Thunder Mobile est un nouveau jeu de combat où vous participez à des batailles sur des véhicules légendaires. Prenez le contrôle d\'avions, de chars et de navires de guerre dans des combats épiques.',
      },
      lastUpdated: " ",
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.gaijinent.wtm',
      supportedLanguages: ['en', 'fr'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'en': 'Cryptomania - Trading Simulator',
        'fr': 'Cryptomania - Simulateur de Trading',
      },
      developer: 'Edusystems OU',
      imagePath:
          'https://images.pexels.com/photos/1670977/pexels-photo-1670977.jpeg',
      descriptions: {
        'en':
            'Learn to trade cryptocurrencies with this realistic simulator. No real money is involved, making it perfect for risk-free practice.',
        'fr':
            'Apprenez à trader les crypto-monnaies avec ce simulateur réaliste. Aucune somme d\'argent réelle n\'est impliquée, ce qui le rend parfait pour la pratique sans risque.',
      },
      lastUpdated: " ",
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.cryptomania.trading',
      supportedLanguages: ['en', 'fr'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'en': 'Last Day on Earth: Survival',
        'fr': 'Last Day on Earth: Survie',
      },
      developer: 'Kefir!',
      imagePath:
          'https://images.pexels.com/photos/194511/pexels-photo-194511.jpeg',
      descriptions: {
        'en':
            'Survive in a post-apocalyptic world filled with zombies and dangers. Craft, build your shelter, and fight for your life.',
        'fr':
            'Survivez dans un monde post-apocalyptique rempli de zombies et de dangers. Fabriquez, construisez votre abri et combattez pour votre vie.',
      },
      lastUpdated: " ",
      successes: '0/5',
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.kefirgames.dayr',
      supportedLanguages: ['en', 'fr'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3', // Exemple de fichier audio
    ),

    // Items disponibles uniquement en anglais (3 éléments)
    LibraryItem(
      titles: {
        'en': 'Modern Combat 5: Mobile FPS (English Only)',
      },
      developer: 'Gameloft SE',
      imagePath:
          'https://images.pexels.com/photos/371924/pexels-photo-371924.jpeg',
      descriptions: {
        'en':
            'Experience immersive FPS with high-quality graphics and intense multiplayer battles. Join squads and dominate the battlefield.',
      },
      lastUpdated: " ",
      successes: '0/54',
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.gameloft.android.ANMP.GloftM5HM',
      supportedLanguages: ['en'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'en': 'Dragon City: Mobile Adventure (English Only)',
      },
      developer: 'Socialpoint',
      imagePath:
          'https://images.pexels.com/photos/707837/pexels-photo-707837.jpeg',
      descriptions: {
        'en':
            'Raise and train your dragons, build a floating city, and battle opponents in epic battles to become the dragon master.',
      },
      lastUpdated: " ",
      successes: '0/20',
      downloadLink:
          'https://play.google.com/store/apps/details?id=es.socialpoint.DragonCity',
      supportedLanguages: ['en'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'en': 'Football Rivals: Online Game (English Only)',
      },
      developer: 'Green Horse Games',
      imagePath:
          'https://images.pexels.com/photos/2708981/pexels-photo-2708981.jpeg',
      descriptions: {
        'en':
            'Compete against players worldwide in this exciting online football game. Build your team, train your players, and lead them to victory.',
      },
      lastUpdated: " ",
      successes: '0/8',
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.football.rivals',
      supportedLanguages: ['en'],
      audioPath:
          'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3', // Exemple de fichier audio
    ),

    // Items disponibles uniquement en français (2 éléments)
    LibraryItem(
      titles: {
        'fr': 'Sniper Fury: Jeu de Tir FPS (Français Seulement)',
      },
      developer: 'Gameloft SE',
      imagePath:
          'https://images.pexels.com/photos/9859348/pexels-photo-9859348.jpeg',
      descriptions: {
        'fr':
            'Devenez le tireur d\'élite ultime dans ce jeu de tir intense. Accomplissez des missions, éliminez des cibles et améliorez votre arsenal.',
      },
      lastUpdated: " ",
      successes: '0/73',
      downloadLink:
          'https://play.google.com/store/apps/details?id=com.gameloft.android.ANMP.GloftFHM',
      supportedLanguages: ['fr'],
      audioPath:
          'https://abceebosjkksjvppxbty.supabase.co/storage/v1/object/public/videos//BUGA.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'fr': 'Assoluto Racing (Français Seulement)',
      },
      developer: 'Infinity Vector LLC',
      imagePath:
          'https://images.pexels.com/photos/123335/pexels-photo-123335.jpeg',
      descriptions: {
        'fr':
            'Découvrez une physique de course réaliste et des graphismes époustouflants. Collectionnez et personnalisez des voitures de haute performance dans ce simulateur de course.',
      },
      lastUpdated: " ",
      downloadLink:
          'https://play.google.com/store/apps/apps/details?id=com.infinityvector.assolutoracing',
      supportedLanguages: ['fr'],
      audioPath:
          'https://abceebosjkksjvppxbty.supabase.co/storage/v1/object/public/videos//Alakini.m4a', // Exemple de fichier audio
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initializeLocalizedStrings();
    _initializeLibraryData();
  }

  // Initialise les chaînes de caractères localisées en fonction de la langue actuelle.
  void _initializeLocalizedStrings() {
    if (widget.languageCode == 'fr') {
      _localizedStrings = {
        'libraryTitle': 'Bibliothèque',
        'successes': 'Réussites :',
        'lastUpdated': 'Dernière mise à jour :',
        'download': 'Télécharger',
        'share': 'Partager',
        'couldNotLaunch': 'Impossible de lancer',
        'playAudio': 'Écouter l\'audio',
      };
    } else {
      // 'en' or any other language
      _localizedStrings = {
        'libraryTitle': 'Library',
        'successes': 'Successes:',
        'lastUpdated': 'Last updated:',
        'download': 'Download',
        'share': 'Share',
        'couldNotLaunch': 'Could not launch',
        'playAudio': 'Play Audio',
      };
    }
  }

  // Filtre la liste complète des éléments de la bibliothèque pour n'afficher que ceux
  // qui supportent la langue actuelle de l'application.
  void _initializeLibraryData() {
    _libraryItems = _allLibraryItems
        .where((item) => item.supportedLanguages.contains(widget.languageCode))
        .toList();
  }

  // Affiche une boîte de dialogue détaillée pour un élément de la bibliothèque sélectionné.
  void _showGameDescriptionDialog(BuildContext context, LibraryItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[850],
          title: Text(
            item.getLocalizedTitle(
                widget.languageCode), // Affiche le titre localisé
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.network(
                    // Utilise Image.network pour les URL
                    item.imagePath,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  item.developer, // Le développeur n'est pas localisé dans ce modèle
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 10),
                Text(
                  item.getLocalizedDescription(
                      widget.languageCode), // Affiche la description localisée
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 10),
                if (item.successes != null)
                  Text(
                    '${_localizedStrings['successes']} ${item.successes}', // Texte localisé
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                const SizedBox(height: 10),
                Text(
                  '${_localizedStrings['lastUpdated']} ${item.lastUpdated}', // Texte localisé
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        if (item.downloadLink != null) {
                          final Uri url = Uri.parse(item.downloadLink!);
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(
                                      '${_localizedStrings['couldNotLaunch']} ${item.downloadLink}')), // Texte localisé
                            );
                          }
                        }
                      },
                      icon: const Icon(Icons.download),
                      label:
                          Text(_localizedStrings['download']), // Texte localisé
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        Share.share(
                            '${item.getLocalizedTitle(widget.languageCode)}\n${item.getLocalizedDescription(widget.languageCode)}\n${item.downloadLink ?? ''}');
                      },
                      icon: const Icon(Icons.share),
                      label: Text(_localizedStrings['share']), // Texte localisé
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
                if (item.audioPath !=
                    null) // Affiche le bouton "Play Audio" si un chemin audio existe
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Center(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // Navigue vers la page AudioPlayerPage en passant les informations nécessaires
                          if (item.audioPath != null) {
                            print(
                                'Navigating to AudioPlayerPage with URL: ${item.audioPath}');
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => AudioPlayerPage(
                                  audioUrl: item.audioPath!,
                                  title: item
                                      .getLocalizedTitle(widget.languageCode),
                                  languageCode: widget.languageCode,
                                ),
                              ),
                            );
                          } else {
                            print('Audio path is null, cannot navigate.');
                          }
                        },
                        icon: const Icon(Icons.volume_up),
                        label: Text(
                            _localizedStrings['playAudio']), // Texte localisé
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Couleur de fond

      body: Container(
        color: Colors.black87, // Couleur de fond du corps
        child: ListView.builder(
          itemCount: _libraryItems.length,
          itemBuilder: (context, index) {
            final item = _libraryItems[index];
            return Card(
              color: Colors.grey[900], // Couleur de la carte
              margin:
                  const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    // Utilise Image.network pour les URL
                    item.imagePath,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  item.getLocalizedTitle(
                      widget.languageCode), // Affiche le titre localisé
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  item.developer, // Le développeur n'est pas localisé dans ce modèle
                  style: const TextStyle(color: Colors.grey),
                ),
                trailing:
                    const Icon(Icons.arrow_forward_ios, color: Colors.white),
                onTap: () {
                  // Navigue vers la page AudioPlayerPage en passant les informations nécessaires
                  if (item.audioPath != null) {
                    print(
                        'Navigating to AudioPlayerPage with URL: ${item.audioPath}');
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => AudioPlayerPage(
                          audioUrl: item.audioPath!,
                          title: item.getLocalizedTitle(widget.languageCode),
                          languageCode: widget.languageCode,
                        ),
                      ),
                    );
                  } else {
                    print('Audio path is null, cannot navigate.');
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
