import 'package:flutter/foundation.dart';
import '../../data/mock_data.dart';
import '../../data/models/models.dart';

class AppState extends ChangeNotifier {
  // Auth
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  // Active tab
  int _currentTab = 0;
  int get currentTab => _currentTab;

  void setTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  // Category filter
  String _selectedCategory = 'all';
  String get selectedCategory => _selectedCategory;

  void setCategory(String cat) {
    _selectedCategory = cat;
    notifyListeners();
  }

  // Favorites toggle
  void toggleFavorite(int listingId) {
    final idx = listings.indexWhere((l) => l.id == listingId);
    if (idx != -1) {
      listings[idx].favorite = !listings[idx].favorite;
      notifyListeners();
    }
  }

  // Filtered listings
  List<Listing> get filteredListings {
    if (_selectedCategory == 'all') return listings;
    return listings.where((l) => l.type == _selectedCategory).toList();
  }

  List<Listing> get favoriteListings => listings.where((l) => l.favorite).toList();

  // Chat threads (mutable for sending messages)
  final List<ChatThread> _threads = chatThreads;
  List<ChatThread> get threads => _threads;

  void sendMessage(String threadId, String text) {
    final idx = _threads.indexWhere((t) => t.id == threadId);
    if (idx == -1) return;
    final now = DateTime.now();
    final timeStr = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    _threads[idx].messages.add(ChatMessage(
      id: 'm-${DateTime.now().millisecondsSinceEpoch}',
      author: 'me',
      text: text,
      time: timeStr,
    ));
    notifyListeners();
  }
}
