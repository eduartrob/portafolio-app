import 'package:flutter/foundation.dart';
import '../../data/models/github_user.dart';
import '../../data/models/repository.dart';
import '../../data/models/skill.dart';
import '../../data/datasources/github_datasource.dart';

/// ViewModel for the portfolio screen using Provider
class PortfolioViewModel extends ChangeNotifier {
  final GitHubService _githubService = GitHubService();
  final String username;

  // State
  GitHubUser? _user;
  List<Repository> _repositories = [];
  bool _isLoading = true;
  String? _error;
  int _selectedTabIndex = 0;

  // Getters
  GitHubUser? get user => _user;
  List<Repository> get repositories => _repositories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get selectedTabIndex => _selectedTabIndex;
  List<Skill> get skills => Skill.defaultSkills;

  PortfolioViewModel({required this.username}) {
    _loadData();
  }

  /// Load all data from GitHub API
  Future<void> _loadData() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Fetch user and repos in parallel
      final results = await Future.wait([
        _githubService.fetchUser(username),
        _githubService.fetchRepositories(username, perPage: 12),
      ]);

      _user = results[0] as GitHubUser;
      _repositories = results[1] as List<Repository>;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Refresh data
  Future<void> refresh() async {
    await _loadData();
  }

  /// Change selected tab (Projects / Stack)
  void setSelectedTab(int index) {
    if (_selectedTabIndex != index) {
      _selectedTabIndex = index;
      notifyListeners();
    }
  }
}
