import 'package:flutter/material.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/event_card.dart';
import 'event_detail_screen.dart';
import 'filter_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeViewModel _viewModel = HomeViewModel();

  @override
  void initState() {
    super.initState();
    _viewModel.addListener(_onViewModelChange);
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onViewModelChange);
    _viewModel.dispose();
    super.dispose();
  }

  void _onViewModelChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eventos de Aventura'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
                  Navigator.pushNamed(context, SettingsScreen.routeName);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _viewModel.selectedCategory == null
                      ? 'Todos los eventos'
                      : 'Categoría: ${_viewModel.selectedCategory}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton.icon(
                  onPressed: () async {
                    // Navegación con retorno de información:
                    // Esperamos el resultado (la categoría seleccionada).
                    final result = await Navigator.push<String>(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FilterScreen(),
                      ),
                    );

                    if (result != null) {
                      _viewModel.applyFilter(result);
                    }
                  },
                  icon: const Icon(Icons.filter_list),
                  label: const Text('Filtrar'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _viewModel.isLoading
                ? const Center(child: CircularProgressIndicator())
                : _viewModel.events.isEmpty
                    ? const Center(child: Text('No hay eventos para esta categoría'))
                    : ListView.builder(
                        itemCount: _viewModel.events.itemCount,
                        itemBuilder: (context, index) {
                          final event = _viewModel.events[index];
                          return EventCard(
                            event: event,
                            onTap: () {
                              // Navegación Push (directo/Type-Safe):
                              // Pasamos el objeto completo al constructor.
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EventDetailScreen(event: event),
                                ),
                              );
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

// Extension to help with list access if needed, though simple list is fine.
extension ListUtils on List {
  int get itemCount => length;
}
