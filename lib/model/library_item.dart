class LibraryItem {
  final Map<String, String> titles; // Changed to Map for localized titles

  final String imagePath;

  final List<String>
      supportedLanguages; // New: List of languages this item is available in
  final String? audioPath; // New: Path to the audio file for this item

  LibraryItem({
    required this.titles,
    required this.imagePath,
    this.supportedLanguages = const [
      'en',
      'fr'
    ], // Default to both if not specified
    this.audioPath, // Initialize audioPath
  });

  // Helper to get localized title
  String getLocalizedTitle(String localeCode) {
    return titles[localeCode] ??
        titles['en'] ??
        ''; // Fallback to English or empty
  }


}
