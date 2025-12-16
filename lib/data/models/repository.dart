/// Model representing a GitHub repository
class Repository {
  final String name;
  final String? description;
  final String? language;
  final String htmlUrl;
  final int stargazersCount;
  final int forksCount;
  final DateTime updatedAt;

  Repository({
    required this.name,
    this.description,
    this.language,
    required this.htmlUrl,
    required this.stargazersCount,
    required this.forksCount,
    required this.updatedAt,
  });

  factory Repository.fromJson(Map<String, dynamic> json) {
    return Repository(
      name: json['name'] ?? '',
      description: json['description'],
      language: json['language'],
      htmlUrl: json['html_url'] ?? '',
      stargazersCount: json['stargazers_count'] ?? 0,
      forksCount: json['forks_count'] ?? 0,
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Get color for the language indicator dot
  int get languageColor {
    final colors = {
      'Dart': 0xFF00B4AB,
      'JavaScript': 0xFFF1E05A,
      'TypeScript': 0xFF3178C6,
      'Python': 0xFF3572A5,
      'Java': 0xFFB07219,
      'Kotlin': 0xFFA97BFF,
      'Swift': 0xFFFA7343,
      'Shell': 0xFF89E051,
      'HTML': 0xFFE34C26,
      'CSS': 0xFF563D7C,
      'C++': 0xFFF34B7D,
      'Go': 0xFF00ADD8,
      'Rust': 0xFFDEA584,
    };
    return colors[language] ?? 0xFF8B949E;
  }
}
