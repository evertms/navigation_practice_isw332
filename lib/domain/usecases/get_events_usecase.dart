import '../entities/event.dart';
import '../repositories/event_repository.dart';

class GetEventsUseCase {
  final EventRepository _repository;

  GetEventsUseCase(this._repository);

  Future<List<Event>> execute() async {
    try {
      return await _repository.getEvents();
    } catch (e) {
      // In a real app, we would have a custom error handling strategy
      rethrow;
    }
  }
}
