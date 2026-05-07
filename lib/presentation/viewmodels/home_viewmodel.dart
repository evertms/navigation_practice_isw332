import 'package:flutter/material.dart';
import '../../domain/entities/event.dart';
import '../../domain/usecases/get_events_usecase.dart';

class HomeViewModel extends ChangeNotifier {
  final GetEventsUseCase _getEventsUseCase;

  List<Event> _allEvents = [];
  List<Event> _filteredEvents = [];
  String? _selectedCategory;
  bool _isLoading = false;
  String? _errorMessage;

  List<Event> get events => _filteredEvents;
  String? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  HomeViewModel({required GetEventsUseCase getEventsUseCase})
      : _getEventsUseCase = getEventsUseCase {
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allEvents = await _getEventsUseCase.execute();
      _applyFiltering();
    } catch (e) {
      _errorMessage = 'Error al cargar los eventos: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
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
