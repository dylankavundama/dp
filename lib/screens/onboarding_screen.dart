// onboarding_screen.dart
import 'package:dp/styles.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  Future<void> _markOnboardingCompleteAndNavigate(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboardingCompleted', true);
    await prefs.setString(
        'languageCode', languageCode); // Sauvegarde la langue choisie
    if (languageCode == 'en') {
      Navigator.of(context).pushReplacementNamed('/home_en');
    } else {
      Navigator.of(context).pushReplacementNamed('/home_fr');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Textes en anglais

    // Textes en français
    final List<Map<String, String>> onboardingDataFR = [
      {
        'title': "Découvrez de Nouvelles Fonctionnalités",
        'description': "Explorez toutes les fonctionnalités incroyables.",
        'image': 'assets/a.jpg',
      },
      {
        'title': "Restez Connecté",
        'description': "Connectez-vous avec vos amis et votre famille.",
        'image': 'assets/b.jpg',
      },
      {
        'title': "Commencez",
        'description': "Commençons votre voyage !",
        'image': 'assets/c.jpg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black, // Changed background color here
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children: [
              // Pages d'onboarding (affichage statique, peut être localisé manuellement ici)
              _buildOnboardingPage(
                context,
                title: 'Welcome \nBienvenue!', // Ou localisez via un simple Map
                description: '',
                image: 'assets/logo.png',
              ),
              // _buildOnboardingPage(
              //   context,
              //   title: 'Explore!',
              //   description: 'Discover new features and content.',
              //   image: 'assets/b.png',
              // ),
              // _buildOnboardingPage(
              //   context,
              //   title: 'Get Started!',
              //   description: 'Let\'s begin your journey.',
              //   image: 'assets/c.jpg',
              // ),
              _buildLanguageSelectionPage(context),
            ],
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage < 3)
                  TextButton(
                    onPressed: () {
                      // Quand on "skip", on peut naviguer vers une page par défaut
                      // ou laisser l'utilisateur choisir la langue plus tard.
                      // Pour l'exemple, on peut le rediriger vers la sélection de langue.
                      _pageController.animateToPage(
                        3,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                    child: const Text("Skip",
                        style: TextStyle(
                            color: Colors.white70)), // Localisez directement
                  ),
                if (_currentPage < 3)
                  Row(
                    children: List.generate(
                        3, (index) => _buildDot(index, _currentPage)),
                  ),
                if (_currentPage < 3)
                  ElevatedButton(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.green, // Keep green for Next button
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Next"), // Localisez directement
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(BuildContext context,
      {required String title,
      required String description,
      required String image}) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 250),
          const SizedBox(height: 40),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white), // Ensure text color is white
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            description,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: Colors.white70), // Ensure text color is white
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index, int currentPage) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      height: 10,
      width: currentPage == index ? 24 : 10,
      decoration: BoxDecoration(
        color: currentPage == index ? Colors.green : Colors.grey,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Widget _buildLanguageSelectionPage(BuildContext context) {
    return Container(
      color:
          backgrnd, // Changed background color here for language selection page
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose your language', // Localisez directement
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                _markOnboardingCompleteAndNavigate('en');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text(
                'English',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _markOnboardingCompleteAndNavigate('fr');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text(
                'Français',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
