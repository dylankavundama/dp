// main.dart
import 'package:dp/dream_analyser.dart';
import 'package:dp/screens/audio.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

// Importez vos écrans
import 'package:dp/screens/splash_screen.dart';
import 'package:dp/screens/onboarding_screen.dart';
import 'package:dp/screens/home_page_en.dart';
import 'package:dp/screens/home_page_fr.dart';
 
import 'package:dp/screens/library_screen.dart'; // Assurez-vous que c'est importé
 


// Remplacez ceci par votre véritable ID d'application OneSignal
const String oneSignalAppId = "e8bb99b1-0d50-4e4c-be90-d2dcf1d4f1d4";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation de OneSignal avec la nouvelle API (v5.0.0+)
  // OneSignal.Debug.setLogLevel(OSLogLevel.verbose); // Optionnel: pour le débogage
  // OneSignal.Debug.setAlertLevel(OSLogLevel.none); // Optionnel: pour le débogage

  // OneSignal.initialize(oneSignalAppId);

  // // Demander la permission de notification à l'utilisateur
  // // (Cela affichera une boîte de dialogue native pour la permission)
  // OneSignal.Notifications.requestPermission(true).then((accepted) {
  //   print("Notification permission accepted: $accepted");
  // });

  // // Configurer les gestionnaires d'événements pour les notifications
  // OneSignal.Notifications.addForegroundWillDisplayListener((event) {
  //   /// Complete with `event.preventDefault()` to stop the notification from displaying.
  //   print('NOTIFICATION WILL DISPLAY: ${event.notification.jsonRepresentation()}');
  //   // CORRECTION ICI : Utilisez event.notification.display() pour afficher la notification
  //   event.notification.display(); // Affiche la notification si l'application est au premier plan
  // });

  // OneSignal.Notifications.addClickListener((event) {
  //   print('NOTIFICATION CLICKED: ${event.notification.jsonRepresentation()}');
  //   // Gérer l'ouverture d'une notification
  //   print('Notification ouverte: ${event.notification.body}');
  //   // Vous pouvez ajouter ici une logique de navigation basée sur la notification
  // });

  // Récupérer la langue stockée localement
  final prefs = await SharedPreferences.getInstance();
  final String? storedLanguageCode = prefs.getString('languageCode');
  Locale initialLocale = storedLanguageCode != null ? Locale(storedLanguageCode) : const Locale('en'); // Default to English if not set

  runApp(MyApp(initialLocale: initialLocale));
}

class MyApp extends StatelessWidget {
  final Locale initialLocale;

  const MyApp({super.key, required this.initialLocale});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Divine Presence',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/home_en': (context) => const HomePageEN(),
        '/home_fr': (context) => const HomePageFR(),
      },
      onGenerateRoute: (settings) {
        if (settings.name?.startsWith('/dream_interpreter') ?? false) {
          final String languageCode = settings.arguments as String? ?? 'en';
          return MaterialPageRoute(
            builder: (context) => DreamInterpreterPage(languageCode: languageCode),
          );
        } else if (settings.name?.startsWith('/library') ?? false) {
          final String languageCode = settings.arguments as String? ?? 'en';
          return MaterialPageRoute(
            builder: (context) => LibraryScreen(languageCode: languageCode),
          );
        } else if (settings.name?.startsWith('/audio_player') ?? false) { // Nouvelle route pour le lecteur audio
          final Map<String, dynamic> args = settings.arguments as Map<String, dynamic>;
          final String audioUrl = args['audioUrl'];
          final String title = args['title'];
          final String languageCode = args['languageCode'];
          return MaterialPageRoute(
            builder: (context) => AudioPlayerPage(
              audioUrl: audioUrl,
              title: title,
              languageCode: languageCode,
            ),
          );
        }
        return null;
      },
    );
  }
}
