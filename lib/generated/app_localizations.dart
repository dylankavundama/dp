// GENERATED CODE - DO NOT MODIFY BY HAND
//
// Ce fichier est généré automatiquement par Flutter.
// NE PAS MODIFIER MANUELLEMENT CE FICHIER.

import 'package:flutter/widgets.dart'; // Nécessaire pour Locale et BuildContext
import 'package:flutter/foundation.dart'; // Nécessaire pour SynchronousFuture
import 'package:intl/intl.dart'; // Nécessaire pour Intl.message et Intl.defaultLocale

// --- 1. La classe AppLocalizations (Contient vos méthodes pour les chaînes) ---
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  // Méthode statique pour obtenir l'instance d'AppLocalizations depuis le contexte
  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  // Méthode statique pour vérifier si une locale est supportée
  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  // Liste des locales supportées par votre application
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en', ''), // Anglais
    Locale('fr', ''), // Français
  ];

  // --- Vos chaînes de caractères traduites pour l'application ---

  String get appName {
    return Intl.message(
      'My Multilingual App',
      name: 'appName',
      desc: 'Nom de l\'application',
      locale: locale.languageCode,
    );
  }

  String get welcomeTitle {
    return Intl.message(
      'Welcome!',
      name: 'welcomeTitle',
      desc: 'Titre de bienvenue',
      locale: locale.languageCode,
    );
  }

  // --- Chaînes pour l'Onboarding ---
  String get onboardingPage1Title {
    return Intl.message(
      'Discover New Features',
      name: 'onboardingPage1Title',
      desc: 'Titre de la page 1 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  String get onboardingPage1Description {
    return Intl.message(
      'Explore all the amazing functionalities.',
      name: 'onboardingPage1Description',
      desc: 'Description de la page 1 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  String get onboardingPage2Title {
    return Intl.message(
      'Stay Connected',
      name: 'onboardingPage2Title',
      desc: 'Titre de la page 2 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  String get onboardingPage2Description {
    return Intl.message(
      'Connect with your friends and family.',
      name: 'onboardingPage2Description',
      desc: 'Description de la page 2 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  String get onboardingPage3Title {
    return Intl.message(
      'Get Started',
      name: 'onboardingPage3Title',
      desc: 'Titre de la page 3 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  String get onboardingPage3Description {
    return Intl.message(
      'Let\'s begin your journey!',
      name: 'onboardingPage3Description',
      desc: 'Description de la page 3 de l\'onboarding',
      locale: locale.languageCode,
    );
  }

  // --- Boutons d'Onboarding ---
  String get nextButton {
    return Intl.message(
      'Next',
      name: 'nextButton',
      desc: 'Texte du bouton suivant',
      locale: locale.languageCode,
    );
  }

  String get skipButton {
    return Intl.message(
      'Skip',
      name: 'skipButton',
      desc: 'Texte du bouton passer',
      locale: locale.languageCode,
    );
  }

  String get doneButton {
    return Intl.message(
      'Done',
      name: 'doneButton',
      desc: 'Texte du bouton terminer',
      locale: locale.languageCode,
    );
  }

  // --- Sélecteur de Langue ---
  String get chooseLanguage {
    return Intl.message(
      'Choose your language',
      name: 'chooseLanguage',
      desc: 'Texte pour choisir la langue',
      locale: locale.languageCode,
    );
  }

  String get french {
    return Intl.message(
      'French',
      name: 'french',
      desc: 'Nom de la langue française',
      locale: locale.languageCode,
    );
  }

  String get english {
    return Intl.message(
      'English',
      name: 'english',
      desc: 'Nom de la langue anglaise',
      locale: locale.languageCode,
    );
  }

  String get saveAndContinue {
    return Intl.message(
      'Save and Continue',
      name: 'saveAndContinue',
      desc: 'Texte du bouton enregistrer et continuer',
      locale: locale.languageCode,
    );
  }

  // --- Page d'Accueil ---
  String get homePageTitle {
    return Intl.message(
      'Divine Presence',
      name: 'homePageTitle',
      desc: 'Titre de la page d\'accueil',
      locale: locale.languageCode,
    );
  }

  String get gameOfTheWeek {
    return Intl.message(
      'Welcome',
      name: 'gameOfTheWeek',
      desc: 'Titre de la section Jeu de la semaine',
      locale: locale.languageCode,
    );
  }

  String get continuePlaying {
    return Intl.message(
      'Continue playing',
      name: 'continuePlaying',
      desc: 'Titre de la section Continuer à jouer',
      locale: locale.languageCode,
    );
  }

  String get play {
    return Intl.message(
      'Play',
      name: 'play',
      desc: 'Texte du bouton Jouer',
      locale: locale.languageCode,
    );
  }

  String get playMobileGamesOnPC {
    return Intl.message(
      'Play mobile games on PC',
      name: 'playMobileGamesOnPC',
      desc: 'Titre de la section Jouer à des jeux mobiles sur PC',
      locale: locale.languageCode,
    );
  }

  String get learnMore {
    return Intl.message(
      'Learn more',
      name: 'learnMore',
      desc: 'Texte du bouton En savoir plus',
      locale: locale.languageCode,
    );
  }

  String get homeTab {
    return Intl.message(
      'Home',
      name: 'homeTab',
      desc: 'Label de l\'onglet Accueil',
      locale: locale.languageCode,
    );
  }

  String get libraryTab {
    return Intl.message(
      'Library',
      name: 'libraryTab',
      desc: 'Label de l\'onglet Bibliothèque',
      locale: locale.languageCode,
    );
  }

  String get profileTab {
    return Intl.message(
      'Tools',
      name: 'profileTab',
      desc: 'Label de l\'onglet Profil',
      locale: locale.languageCode,
    );
  }

  // --- Loader ---
  String get loadingText {
    return Intl.message(
      'Loading...',
      name: 'loadingText',
      desc: 'Texte affiché pendant le chargement',
      locale: locale.languageCode,
    );
  }
}

// --- 2. Le Délégué de Localisation (Gère le chargement des localisations) ---
class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    // Retourne true si la langue est supportée par notre application
    return AppLocalizations.supportedLocales.contains(locale);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    // Charge l'instance d'AppLocalizations pour la locale donnée
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
