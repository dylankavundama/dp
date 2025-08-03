// library_screen.dart
import 'package:dp/model/library_item.dart';
import 'package:dp/screens/audio.dart';
import 'package:flutter/material.dart';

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
    // Items disponibles uniquement en anglais (3 éléments)

 


    LibraryItem(
      titles: {
        'en': 'You_re Going To Make It)',
      },
      imagePath:
          'https://img.freepik.com/vecteurs-libre/heureux-jeune-couple-s-amusant-fille-mec-dansant-fete-celebrant-illustration-plate-bonnes-nouvelles_74855-10820.jpg?semt=ais_hybrid&w=740',
      supportedLanguages: ['en'],
      audioPath:
          'https://winnercompany.net/audio/en/You_re Going To Make It - Christian Inspirational _ Motivational Video(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'en': 'Rise Up In Faith',
      },

      imagePath:
          'https://img.freepik.com/free-photo/rear-view-back-young-asian-hiking-woman-standing-riseup-hands-with-happy-trail-nature-forest-copy-space_1150-57142.jpg?semt=ais_hybrid&w=740&q=80',

      supportedLanguages: ['en'],
      audioPath:
          'http://winnercompany.net/audio/en/RISE UP IN FAITH ᴴᴰ _ Christian Motivation(MP3_160K).mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'en': 'Keep Your Faith',
      },

      imagePath:
          'https://img.freepik.com/free-photo/silhouette-handsome-asian-man-praying_1150-861.jpg?semt=ais_hybrid&w=740&q=80',

      supportedLanguages: ['en'],
      audioPath:
          'http://winnercompany.net/audio/en/Keep Your Faith - Best Motivational Speech(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'en': 'God uses hard times to make us Do Hard Things',
      },

      imagePath:
          'https://img.freepik.com/vector-premium/papeleo-oficina-trabajador-oficina-pila-documentos-concepto-hombre-trabajo-oficina-estres-exceso-trabajo-burocracia-exceso-trabajo_87946-4142.jpg?semt=ais_hybrid&w=740',

      supportedLanguages: ['en'],
      audioPath:
          'http://winnercompany.net/audio/en/GOD USES HARD TIMES TO MAKE US _ Do Hard Things - Inspirational _ Motivational Video(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'en': 'Don_t be defeated God Is Greate',
      },

      imagePath:
          'https://christian-faith.com/wp-content/uploads/2007/02/eb32b00c2bf1073ecd0b470de7444e90fe76e7d111b0194395f8c9_640_God-is-light.jpg',

      supportedLanguages: ['en'],
      audioPath:
          'http://winnercompany.net/audio/en/DON_T BE DEFEATED _ God Is Greater - Inspirational _ Motivational Video(MP3_160K).mp3', // Exemple de fichier audio
    ),
    // ------------------Items disponibles uniquement en français---------------
    LibraryItem(
      titles: {
        'fr': "Et si la montagne c_était toi ",
      },
      imagePath:
          'https://img.freepik.com/vecteurs-libre/silhouette-chaine-montagnes-design-plat_23-2150491868.jpg?semt=ais_hybrid&w=740&q=80',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Et si la montagne c_était toi _(MP3_160K).mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'fr': "Comment résister aux mauvaises pensées ",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/homme-affaires-crise_1098-16374.jpg?semt=ais_hybrid&w=740',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/a.mp3', // Exemple de fichier audio
    ),
    LibraryItem(
      titles: {
        'fr': "Ta victoire est proche",
      },
      imagePath:
          'https://i.pinimg.com/736x/a6/14/17/a61417f8f8e4b0a004c5b20b05e821f3.jpg',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Ta victoire est proche - Motivation chrétienne(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'fr': "Passer du temps avec Dieu",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/jeune-femme-train-prier_23-2150755529.jpg?semt=ais_hybrid&w=740&q=80',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Passer du temps avec Dieu _saintesprit _pasteurejo _jesus jesus(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'fr': "Réveille-toi",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/main-homme-eteint-reveil-se-reveiller-matin_1150-2901.jpg',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/MOTIVATION CHRÉTIENNE _ RÉVEILLE TOI __(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'fr': "Voici comment prier christ _seigneur",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/gros-plan-jesus-priant_23-2150896395.jpg?semt=ais_items_boosted&w=740',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Voici_ comment prier _ _christ _seigneur _dieu _jesus _film _evangile(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'fr': "Ma parole et vie éternelle",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/homme-lit-bible-mains-homme-bible-gros-plan_169016-62462.jpg?semt=ais_hybrid&w=740&q=80',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Ma parole et vie éternelle _évangile _jesus _film _religion ￼(MP3_160K).mp3', // Exemple de fichier audio
    ),

    LibraryItem(
      titles: {
        'fr': "Les 3 façons dont les démons rentrent",
      },
      imagePath:
          'https://img.freepik.com/photos-gratuite/representation-entite-demoniaque-dans-ombre_23-2151010050.jpg',
      supportedLanguages: ['fr'],
      audioPath:
          'https://winnercompany.net/audio/Les 3 façons dont les démons rentrent(MP3_160K).mp3', // Exemple de fichier audio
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
                const Text(
                  'POOOO',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 10),
                const SizedBox(height: 10),
                const SizedBox(height: 20),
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
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  item.getLocalizedTitle(widget.languageCode),
                  maxLines: 2, // Affiche le titre localisé
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  "", // Le développeur n'est pas localisé dans ce modèle
                  style: TextStyle(color: Colors.grey),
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
