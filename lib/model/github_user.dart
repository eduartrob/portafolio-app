/// Model representing a GitHub user profile
class GitHubUser {
  final String login;
  final String name;
  final String avatarUrl;
  final String bio;
  final String? company;
  final String? blog;
  final int publicRepos;
  final int followers;
  final int following;
  final DateTime createdAt;

  GitHubUser({
    required this.login,
    required this.name,
    required this.avatarUrl,
    required this.bio,
    this.company,
    this.blog,
    required this.publicRepos,
    required this.followers,
    required this.following,
    required this.createdAt,
  });

  factory GitHubUser.fromJson(Map<String, dynamic> json) {
    return GitHubUser(
      login: json['login'] ?? '',
      name: json['name'] ?? json['login'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      bio: json['bio'] ?? '',
      company: json['company'],
      blog: json['blog'],
      publicRepos: json['public_repos'] ?? 0,
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
    );
  }

  /// Calculate years of experience from account creation
  int get yearsOfExperience {
    return DateTime.now().difference(createdAt).inDays ~/ 365;
  }
}
