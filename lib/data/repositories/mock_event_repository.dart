import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';

class MockEventRepository implements EventRepository {
  final List<Event> _events;

  MockEventRepository({List<Event>? initialEvents})
      : _events = initialEvents ??
            [
              Event(
                id: '1',
                title: 'Camping en el Volcán',
                description:
                    'Una experiencia inolvidable bajo las estrellas en las faldas del volcán.',
                category: 'Camping',
                date: DateTime(2026, 5, 15),
                imageUrl: 'https://placehold.co/600x400.png?text=Vulcano+camping',
              ),
              Event(
                id: '2',
                title: 'Fogata Nocturna',
                description:
                    'Noche de cuentos, malvaviscos y música alrededor de la gran fogata.',
                category: 'Fogata',
                date: DateTime(2026, 5, 16),
                imageUrl: 'https://placehold.co/600x400.png?text=Fogata+nocturna',
              ),
              Event(
                id: '3',
                title: 'Senderismo por el Bosque',
                description:
                    'Caminata guiada por los senderos más bellos del bosque nuboso.',
                category: 'Senderismo',
                date: DateTime(2026, 5, 17),
                imageUrl:
                    'https://placehold.co/600x400.png?text=Senderismo+en+el+bosque',
              ),
              Event(
                id: '4',
                title: 'Retiro de Meditación',
                description:
                    'Encuentra tu paz interior en este retiro de fin de semana.',
                category: 'Retiro',
                date: DateTime(2026, 5, 20),
                imageUrl: 'https://placehold.co/600x400.png?text=Retiro+meditacion',
              ),
              Event(
                id: '5',
                title: 'Camping Familiar',
                description:
                    'Diversión para todas las edades en nuestro camping equipado.',
                category: 'Camping',
                date: DateTime(2026, 5, 22),
                imageUrl: 'https://placehold.co/600x400.png?text=Camping+familiar',
              ),
            ];

  @override
  Future<List<Event>> getEvents() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return List.unmodifiable(_events);
    } catch (e) {
      rethrow;
    }
  }
}
