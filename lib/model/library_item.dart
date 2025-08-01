class LibraryItem {
  final Map<String, String> titles; // Changed to Map for localized titles
  final String developer;
  final String imagePath;
  final Map<String, String> descriptions; // Changed to Map for localized descriptions
  final String lastUpdated;
  final String? successes; // Peut être nul si non applicable
  final String? downloadLink; // Lien de téléchargement (optionnel si c'est juste un placeholder)
  final List<String> supportedLanguages; // New: List of languages this item is available in
  final String? audioPath; // New: Path to the audio file for this item

  LibraryItem({
    required this.titles,
    required this.developer,
    required this.imagePath,
    required this.descriptions,
    required this.lastUpdated,
    this.successes,
    this.downloadLink,
    this.supportedLanguages = const ['en', 'fr'], // Default to both if not specified
    this.audioPath, // Initialize audioPath
  });

  // Helper to get localized title
  String getLocalizedTitle(String localeCode) {
    return titles[localeCode] ?? titles['en'] ?? ''; // Fallback to English or empty
  }

  // Helper to get localized description
  String getLocalizedDescription(String localeCode) {
    return descriptions[localeCode] ?? descriptions['en'] ?? ''; // Fallback to English or empty
  }
}
