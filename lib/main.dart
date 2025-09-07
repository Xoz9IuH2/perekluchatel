// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:settings_app/screens/settings_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Импорты ваших файлов
import 'bloc/settings_bloc.dart';
import 'repositories/settings_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final repository = SettingsRepository(prefs: prefs);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final SettingsRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SettingsBloc(repository: repository)..add(LoadSettings()),
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Настройки приложения',
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: state.settings.isDarkTheme
                ? ThemeMode.dark
                : ThemeMode.light,
            home: const SettingsScreen(),
          );
        },
      ),
    );
  }
}