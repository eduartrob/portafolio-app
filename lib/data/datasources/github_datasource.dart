import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/github_user.dart';
import '../models/repository.dart';

/// Service for fetching data from GitHub API
class GitHubService {
  static const String _baseUrl = 'https://api.github.com';

  /// Fetch user profile data
  Future<GitHubUser> fetchUser(String username) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/users/$username'),
      headers: {'Accept': 'application/vnd.github.v3+json'},
    );

    if (response.statusCode == 200) {
      return GitHubUser.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user: ${response.statusCode}');
    }
  }

  /// Fetch user repositories sorted by update time
  Future<List<Repository>> fetchRepositories(String username, {int perPage = 10}) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/users/$username/repos?sort=updated&per_page=$perPage'),
      headers: {'Accept': 'application/vnd.github.v3+json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Repository.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load repositories: ${response.statusCode}');
    }
  }
}
