import 'package:dp/dream_analyser.dart';
import 'package:dp/model/game.dart';
import 'package:dp/screens/game_details_screen.dart';
import 'package:dp/screens/library_screen.dart';
import 'package:dp/styles.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:shimmer/shimmer.dart';
import 'dart:convert';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'dart:io';

class HomePageContent extends StatefulWidget {
  final String languageCode;

  const HomePageContent({super.key, required this.languageCode});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  int _selectedIndex = 0;

  List<Game> _parole = [];
  List<Game> _releve = [];
  Game? _duJour; // Made nullable to handle uninitialized state

  bool _isLoading = true;
  bool _hasError = false;

  final String _cohereApiKey =
      'ASdSwZWbtUR73VdkdtuLilusuwbtJjsb5V17KdRL'; // Replace with your actual API key

  @override
  void initState() {
    super.initState();
    _fetchDailyThought();
    _fetchData();
  }

  Future<void> _fetchDailyThought() async {
    final String prompt = widget.languageCode == 'en'
        ? "Provide an uplifting title, a Christian motivational message to start the day well, accompanied by the original Bible verse, with its exact reference. Format it as follows: 'Title\nBible Verse\nMessage'."
        : "Propose un titre édifiant, un message de motivation chrétienne pour bien commencer la journée, accompagné du verset biblique d’origine, avec sa référence exacte.. Formatez-le comme suit : 'Titre\nVerset biblique\nMessage'.";

    try {
      final response = await http.post(
        Uri.parse('https://api.cohere.ai/v1/generate'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_cohereApiKey',
        },
        body: jsonEncode({
          'prompt': prompt,
          'max_tokens': 200,
          'temperature': 0.8,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final generatedText = data['generations'][0]['text'] as String;
        final lines = generatedText.split('\n');

        if (lines.length >= 3) {
          setState(() {
            _duJour = Game(
              titles: {widget.languageCode: lines[0]},
              subtitles: {widget.languageCode: lines[1]}, // Bible verse
              descriptions: {widget.languageCode: lines[2]}, // Message
              imagePath:
                  'https://images.pexels.com/photos/3759660/pexels-photo-3759660.jpeg',
            );
          });
        } else {
          throw Exception('Cohere API response format is incorrect.');
        }
      } else {
        throw Exception(
            'Failed to load daily thought from Cohere API: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching daily thought: $e');
      // Fallback to static data in case of error
      _initializeStaticGameData();
    }
  }

  void _initializeStaticGameData() {
    setState(() {
      _duJour = Game(
        titles: {
          'en': 'Thought of the Day',
          'fr': 'Pensée du Jour',
        },
        subtitles: {
          'en': 'John 3:16 - For God so loved the world...',
          'fr': 'Jean 3:16 - Car Dieu a tant aimé le monde...',
        },
        descriptions: {
          'en':
              'In the broad sense of the word, thought is a psychic activity, conscious as a whole, which covers the processes by which the synthesis of perceptions coming from the senses is elaborated.',
          'fr':
              'Au sens large du terme, la pensée est une activité psychique, consciente dans son ensemble, qui recouvre les processus par lesquels sont élaborées, en réponse aux perceptions venues des sens, la synthèse des ...',
        },
        imagePath:
            'https://images.pexels.com/photos/3759660/pexels-photo-3759660.jpeg',
      );
    });
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      const paroleUrl = 'https://winnercompany.net/divine/parole_games.php';
      const releveUrl = 'https://winnercompany.net/divine/releve_games.php';

      final responses = await Future.wait([
        http.get(Uri.parse(paroleUrl)),
        http.get(Uri.parse(releveUrl)),
      ]);

      if (responses[0].statusCode == 200 && responses[1].statusCode == 200) {
        final paroleData = json.decode(responses[0].body) as List<dynamic>;
        final releveData = json.decode(responses[1].body) as List<dynamic>;

        setState(() {
          _parole = paroleData.map((json) => Game.fromJson(json)).toList();
          _releve = releveData.map((json) => Game.fromJson(json)).toList();
          _isLoading = false;
        });
      } else {
        throw Exception(
            'Failed to load data from one or more APIs. Status codes: Parole(${responses[0].statusCode}), Relève(${responses[1].statusCode})');
      }
    } catch (e) {
      print('Erreur lors de la récupération des données: $e');
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String currentLocaleCode = widget.languageCode;

    final Map<String, String> localizedTexts = {
      'homePageTitle':
          currentLocaleCode == 'en' ? 'Divine Presence' : 'Présence Divine',
      'gameOfTheWeek':
          currentLocaleCode == 'en' ? 'Thought of the day' : 'Pensée du jour',
      'continuePlaying': currentLocaleCode == 'en'
          ? 'The word of the Lord'
          : 'Parole du seigneur',
      'playMobileGamesOnPC':
          currentLocaleCode == 'en' ? 'My Subconscious' : 'Mon Subconscient',
      'learnMore':
          currentLocaleCode == 'en' ? 'Analyze my Dream' : 'Analyser mon Rêve',
      'homeTab': currentLocaleCode == 'en' ? 'Home' : 'Accueil',
      'mindset': currentLocaleCode == 'en' ? 'Mindset' : 'Mindset',
      'profileTab': currentLocaleCode == 'en' ? 'Tools' : 'Outils',
      'play': currentLocaleCode == 'en' ? 'Play' : 'Jouer',
      'share': currentLocaleCode == 'en' ? 'Share' : 'Partager',
      'errorTitle': currentLocaleCode == 'en'
          ? 'Oops! An error occurred'
          : 'Oups ! Une erreur est survenue',
      'errorMessage': currentLocaleCode == 'en'
          ? 'Failed to load content. Please check your connection and try again.'
          : 'Impossible de charger le contenu. Veuillez vérifier votre connexion et réessayer.',
      'retryButton': currentLocaleCode == 'en' ? 'Try Again' : 'Réessayer',
      'releveTitle': currentLocaleCode == 'en' ? 'Get up' : 'Relève toi',
      'close': currentLocaleCode == 'en' ? 'Close' : 'Fermer',
    };

    final List<Widget> widgetOptions = <Widget>[
      _buildHomePageContent(context, localizedTexts, currentLocaleCode),
      LibraryScreen(languageCode: widget.languageCode),
      const Center(child: Text('Profil Page')),
    ];

    return Scaffold(
      backgroundColor: backgrnd,
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 8.0),
              child: Image.asset('assets/logo.png', height: 33),
            ),
            Text(
              localizedTexts['homePageTitle']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language, color: Colors.white),
            color: Colors.grey[900],
            onSelected: (String newValue) async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.setString('languageCode', newValue);
              if (newValue == 'en') {
                Navigator.of(context).pushReplacementNamed('/home_en');
              } else if (newValue == 'fr') {
                Navigator.of(context).pushReplacementNamed('/home_fr');
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: 'en',
                child: Text('English', style: TextStyle(color: Colors.white)),
              ),
              const PopupMenuItem(
                value: 'fr',
                child: Text('Français', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
      body: widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: localizedTexts['homeTab']!,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.apps),
            label: localizedTexts['mindset']!,
          ),
        ],
      ),
    );
  }

  // --- WIDGET PRINCIPAL AVEC REFRESH INDICATOR ---
  Widget _buildHomePageContent(BuildContext context,
      Map<String, String> localizedTexts, String currentLocaleCode) {
    return RefreshIndicator(
      onRefresh: _fetchData,
      color: Colors.white,
      backgroundColor: Colors.green,
      child: SingleChildScrollView(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GameDetailsScreen(
                  game: _duJour!,
                  languageCode: currentLocaleCode,
                ),
              ),
            );
          },
          child: Container(
            color: Colors.black87,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedTexts['gameOfTheWeek']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _duJour == null
                          ? _buildShimmer(isParole: false)
                          : Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10.0),
                                  child: Image.network(
                                    _duJour!.imagePath,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return _buildImageErrorPlaceholder(
                                          height: 200, isMain: true);
                                    },
                                  ),
                                ),
                                Stack(
                                  alignment: Alignment.bottomRight,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10.0),
                                      child: Image.network(
                                        _duJour!.imagePath,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return _buildImageErrorPlaceholder(
                                              height: 200, isMain: true);
                                        },
                                      ),
                                    ),
                                    Positioned(
                                      bottom:
                                          15, // Adjusted bottom padding for better visual
                                      left: 15, // Adjusted left padding
                                      right:
                                          15, // Added right padding to constrain background width
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                              8.0), // Optional: round the background edges
                                          color: Colors.black.withOpacity(
                                              0.5), // Semi-transparent black background
                                        ),
                                        padding: const EdgeInsets.all(
                                            10.0), // Padding around the text within the background
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisSize: MainAxisSize
                                              .min, // Ensure background fits text content
                                          children: [
                                            Text(
                                              _duJour!.getLocalizedTitle(
                                                  currentLocaleCode),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              _duJour!.getLocalizedSubtitle(
                                                  currentLocaleCode),
                                              style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 14,
                                              ),
                                              maxLines: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedTexts['continuePlaying']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildParoleContent(localizedTexts, currentLocaleCode),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizedTexts['playMobileGamesOnPC']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.network(
                              'https://img.freepik.com/photos-premium/reve-lettres-brillantes-dans-main-lumiere-frappant-visage-generatif-ai-art_62484-16606.jpg?semt=ais_hybrid&w=740&q=80',
                              height: 250,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return _buildImageErrorPlaceholder(
                                    height: 250, isMain: true);
                              },
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.0),
                                color: Colors.black.withOpacity(0.4),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(top: 100),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Text(
                                    //   localizedTexts['learnMore']!,
                                    //   style: const TextStyle(
                                    //     color: Colors.white,
                                    //     fontSize: 14,
                                    //     fontWeight: FontWeight.bold,
                                    //   ),
                                    // ),
                                    const SizedBox(height: 6),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                DreamInterpreterPage(
                                              languageCode: widget.languageCode,
                                            ),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 8),
                                        backgroundColor: Colors.green,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                      ),
                                      child: Text(
                                        localizedTexts['learnMore']!,
                                        style: const TextStyle(
                                            fontSize: 13, color: Colors.white),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                //releve section
                // Padding(
                //   padding: const EdgeInsets.all(25.0),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text(
                //         localizedTexts['releveTitle']!,
                //         style: const TextStyle(
                //           color: Colors.white,
                //           fontSize: 22,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //       const SizedBox(height: 10),
                //       _buildReleveContent(localizedTexts),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- SHIMMER ET ÉTATS DE CHARGEMENT/ERREUR ---
  Widget _buildParoleContent(
      Map<String, String> localizedTexts, String currentLocaleCode) {
    if (_isLoading) {
      return _buildShimmer(isParole: true);
    } else if (_hasError) {
      return _buildErrorState(localizedTexts);
    } else {
      return SizedBox(
        height: 150,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _parole.length,
          itemBuilder: (context, index) {
            return _buildParoleGameItem(_parole[index], currentLocaleCode);
          },
        ),
      );
    }
  }

  Widget _buildReleveContent(Map<String, String> localizedTexts) {
    if (_isLoading) {
      return _buildShimmer(isParole: false);
    } else if (_hasError) {
      return _buildErrorState(localizedTexts);
    } else {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          childAspectRatio: 0.8,
        ),
        itemCount: _releve.length,
        itemBuilder: (context, index) {
          return _buildReleveGameItem(_releve[index]);
        },
      );
    }
  }

  Widget _buildErrorState(Map<String, String> localizedTexts) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, color: Colors.red, size: 50),
            const SizedBox(height: 10),
            Text(localizedTexts['errorTitle']!,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(
              localizedTexts['errorMessage']!,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _fetchData,
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: Text(localizedTexts['retryButton']!,
                  style: const TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmer({required bool isParole}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[850]!,
      highlightColor: Colors.grey[800]!,
      child: isParole
          ? SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    width: 150,
                    margin: const EdgeInsets.only(right: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  );
                },
              ),
            )
          : Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[850],
              ),
            ),
    );
  }

  // --- WIDGETS D'AFFICHAGE DU CONTENU ---
  Widget _buildParoleGameItem(Game game, String languageCode) {
    return GestureDetector(
      onTap: () {
        _showGameDialog(context, game);
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                game.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/logo.png',
                    fit: BoxFit.contain,
                  );
                },
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  color: Colors.black54,
                  child: Text(
                    game.getLocalizedTitle(languageCode),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReleveGameItem(Game game) {
    return GestureDetector(
      onTap: () {
        _showGameDialog(context, game);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey[850],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.network(
                game.imagePath,
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildImageErrorPlaceholder(height: 170);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                game.getLocalizedTitle(widget.languageCode),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageErrorPlaceholder({double? height, bool isMain = false}) {
    return Container(
      color: Colors.black,
      child: Image.asset(
        'assets/logo.png',
        height: 55,
      ),
    );
  }
// Assurez-vous d'importer le package en haut de votre fichier

  void _showGameDialog(BuildContext context, Game game) {
    // Nouvelle fonction asynchrone pour télécharger et partager l'image et le texte
    Future<void> _shareContent() async {
      final String title = game.getLocalizedTitle(widget.languageCode);
      final String subtitle = game.getLocalizedSubtitle(widget.languageCode);
      final String description =
          game.getLocalizedDescription(widget.languageCode);

      // Contenu textuel à partager
      final String contentToShare = '$title\n\n$subtitle\n\n$description';

      try {
        // 1. Télécharger l'image depuis l'URL
        final response = await http.get(Uri.parse(game.imagePath));
        final documentDirectory = await getApplicationDocumentsDirectory();

        // 2. Créer un fichier temporaire
        final imagePath =
            await File('${documentDirectory.path}/image.jpg').create();

        // 3. Écrire les données de l'image dans le fichier
        await imagePath.writeAsBytes(response.bodyBytes);

        // 4. Partager le texte et le fichier image
        await Share.shareXFiles([XFile(imagePath.path)], text: contentToShare);
      } catch (e) {
        // En cas d'erreur de téléchargement ou de partage, on ne partage que le texte
        await Share.share(contentToShare);
        print('Erreur lors du partage avec l\'image: $e');
      }
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.black87,
          contentPadding: EdgeInsets.zero,
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(10.0)),
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.network(
                      game.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildImageErrorPlaceholder(height: 200);
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.getLocalizedTitle(widget.languageCode),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        game.getLocalizedSubtitle(widget.languageCode),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        game.getLocalizedDescription(widget.languageCode),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Bouton de partage
                          IconButton(
                            icon: const Icon(Icons.share, color: Colors.green),
                            onPressed: _shareContent,
                          ),
                          // Bouton de fermeture
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text(
                              widget.languageCode == 'en' ? 'Close' : 'Fermer',
                              style: const TextStyle(color: Colors.green),
                            ),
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
      },
    );
  }
}
