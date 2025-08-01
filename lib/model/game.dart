class Game {
  final Map<String, String> titles;
  final Map<String, String> subtitles;
  final Map<String, String> descriptions;
  final String imagePath;

  Game({
    required this.titles,
    required this.subtitles,
    required this.descriptions,
    required this.imagePath,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    // Fonction utilitaire pour convertir une Map<String, dynamic> en Map<String, String>
    // en gérant les valeurs nulles.
    Map<String, String> _safeMap(Map<String, dynamic>? source) {
      if (source == null) {
        return {};
      }
      return source.map((key, value) {
        // Si la valeur est nulle, on la remplace par une chaîne vide
        return MapEntry(key, value?.toString() ?? '');
      });
    }

    return Game(
      titles: _safeMap(json['titles']),
      subtitles: _safeMap(json['subtitles']),
      descriptions: _safeMap(json['descriptions']),
      imagePath: json['image_path'] ?? '',
    );
  }

  String getLocalizedTitle(String languageCode) {
    return titles[languageCode] ?? titles['en'] ?? '';
  }

  String getLocalizedSubtitle(String languageCode) {
    return subtitles[languageCode] ?? subtitles['en'] ?? '';
  }

  String getLocalizedDescription(String languageCode) {
    return descriptions[languageCode] ?? descriptions['en'] ?? '';
  }
}