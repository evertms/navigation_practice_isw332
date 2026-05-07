import 'package:flutter/material.dart';
import '../../domain/entities/event.dart';
import '../../presentation/views/home_screen.dart';
import '../../presentation/views/event_detail_screen.dart';
import '../../presentation/views/filter_screen.dart';
import '../../presentation/views/settings_screen.dart';

class AppRoutes {
  static const String home = HomeScreen.routeName;
  static const String settings = SettingsScreen.routeName;
  static const String filter = FilterScreen.routeName;
  static const String detail = EventDetailScreen.routeName;

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const HomeScreen(),
        settings: (context) => const SettingsScreen(),
        filter: (context) => const FilterScreen(),
      };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case detail:
        final event = settings.arguments as Event;
        return MaterialPageRoute(
          builder: (context) => EventDetailScreen(event: event),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Ruta no encontrada')),
          ),
        );
    }
  }

  // Navigation helpers
  static void toDetail(BuildContext context, Event event) {
    Navigator.pushNamed(context, detail, arguments: event);
  }

  static Future<String?> toFilter(BuildContext context) {
    return Navigator.pushNamed<String>(context, filter);
  }

  static void toSettings(BuildContext context) {
    Navigator.pushNamed(context, settings);
  }
}
