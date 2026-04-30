import 'package:flutter/material.dart';
import '../../domain/entities/event.dart';
import '../../data/repositories/mock_event_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final MockEventRepository _repository = MockEventRepository();
  
  List<Event> _allEvents = [];
  List<Event> _filteredEvents = [];
  String? _selectedCategory;
  bool _isLoading = false;

  List<Event> get events => _filteredEvents;
  String? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  HomeViewModel() {
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    _isLoading = true;
    notifyListeners();

    _allEvents = await _repository.getEvents();
    _applyFiltering();

    _isLoading = false;
    notifyListeners();
  }

  void applyFilter(String? category) {
    if (category == 'Todos') {
      _selectedCategory = null;
    } else {
      _selectedCategory = category;
    }
    _applyFiltering();
    notifyListeners();
  }

  void _applyFiltering() {
    if (_selectedCategory == null) {
      _filteredEvents = List.from(_allEvents);
    } else {
      _filteredEvents = _allEvents
          .where((event) => event.category == _selectedCategory)
          .toList();
    }
  }
}
