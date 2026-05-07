import '../data/repositories/mock_event_repository.dart';
import '../domain/repositories/event_repository.dart';
import '../domain/usecases/get_events_usecase.dart';
import '../presentation/viewmodels/home_viewmodel.dart';

class DI {
  static final Map<Type, Object Function()> _factories = {};
  static final Map<Type, Object> _singletons = {};

  static void registerFactory<T extends Object>(T Function() factory) {
    _factories[T] = factory;
  }

  /// Registers a singleton instance.
  static void registerSingleton<T extends Object>(T instance) {
    _singletons[T] = instance;
  }

  /// Registers a lazy singleton that is created only when requested.
  static void registerLazySingleton<T extends Object>(T Function() factory) {
    _factories[T] = () {
      if (!_singletons.containsKey(T)) {
        _singletons[T] = factory();
      }
      return _singletons[T]!;
    };
  }

  /// Resolves the dependency.
  static T get<T extends Object>() {
    if (_singletons.containsKey(T)) {
      return _singletons[T] as T;
    }
    
    final factory = _factories[T];
    if (factory != null) {
      final instance = factory();
      // If it's a factory but we want to check if it became a singleton via lazy
      return instance as T;
    }
    
    throw Exception('Dependency of type $T not registered.');
  }

  /// Initializes all dependencies.
  static void init() {
    // 1. Data Sources / Repositories
    registerLazySingleton<EventRepository>(() => MockEventRepository());

    // 2. Use Cases
    registerLazySingleton<GetEventsUseCase>(() => GetEventsUseCase(get<EventRepository>()));

    // 3. ViewModels
    // We use factory for ViewModels as they are usually tied to screen lifecycle
    registerFactory<HomeViewModel>(() => HomeViewModel(getEventsUseCase: get<GetEventsUseCase>()));
  }
}
