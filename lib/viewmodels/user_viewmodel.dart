import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class UserViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  // Master Data (Asli database jo API se aaya)
  List<UserModel> _allUsers = [];

  // Display Data (Jo user ko screen pe nazar aayega - search hone ke baad)
  List<UserModel> _filteredUsers = [];

  bool _isLoading = false;
  String? _errorMessage;

  // Getters for UI
  List<UserModel> get users => _filteredUsers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  UserViewModel() {
    fetchUsers(); // Jaise hi ViewModel paida ho, API call kar de
  }

  Future<void> fetchUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); // UI ko kaho: "Loading spinner chalao"

    try {
      _allUsers = await _apiService.fetchUsers();
      _filteredUsers = _allUsers; // Shuru me saare users dikhao
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners(); // UI ko kaho: "Data aagaya hai, rebuild ho jao"
    }
  }

  // ENTERPRISE FEATURE: Instant Local Search (Zero API cost)
  void searchUsers(String query) {
    if (query.isEmpty) {
      _filteredUsers = _allUsers;
    } else {
      _filteredUsers = _allUsers.where((user) {
        final nameMatch = user.name.toLowerCase().contains(query.toLowerCase());
        final emailMatch = user.email.toLowerCase().contains(query.toLowerCase());
        return nameMatch || emailMatch;
      }).toList();
    }
    notifyListeners(); // UI ko kaho: "Sirf matching result dikhao"
  }
}