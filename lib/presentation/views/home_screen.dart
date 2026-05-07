import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../di/dependency_injection.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/event_card.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    // Resolving the ViewModel from the DI container
    _viewModel = DI.get<HomeViewModel>();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Eventos de Aventura'),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () => AppRoutes.toSettings(context),
              ),
            ],
          ),
          body: Column(
            children: [
              if (_viewModel.errorMessage != null)
                Container(
                  width: double.infinity,
                  color: Theme.of(context).colorScheme.errorContainer,
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    _viewModel.errorMessage!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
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
                        final result = await AppRoutes.toFilter(context);
                        if (!mounted) return;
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
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text('No hay eventos para esta categoría'),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: _viewModel.fetchEvents,
                                  child: const Text('Reintentar'),
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: _viewModel.events.length,
                            itemBuilder: (context, index) {
                              final event = _viewModel.events[index];
                              return EventCard(
                                event: event,
                                onTap: () => AppRoutes.toDetail(context, event),
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
