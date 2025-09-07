// settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/settings_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _userNameController;

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController();
  }

  @override
  void dispose() {
    _userNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки приложения'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<SettingsBloc, SettingsState>(
          listener: (context, state) {
            if (!state.isLoading && state.error == null) {
              final currentText = _userNameController.text;
              final newText = state.settings.userName;

              if (currentText != newText) {
                _userNameController.text = newText;
                _userNameController.selection = TextSelection.fromPosition(
                  TextPosition(offset: newText.length),
                );
              }
            }
          },
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.error != null) {
              return Center(child: Text('Ошибка: ${state.error}'));
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // переключалка темы
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Тёмная тема',
                      style: TextStyle(fontSize: 16),
                    ),
                    Switch(
                      value: state.settings.isDarkTheme,
                      onChanged: (value) {
                        context.read<SettingsBloc>().add(ToggleTheme(value));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // поле ввода
                TextField(
                  controller: _userNameController,
                  decoration: const InputDecoration(
                    labelText: 'Введите свое имя',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    context.read<SettingsBloc>().add(UpdateUserName(value));
                  },
                ),
                const SizedBox(height: 20),

                // тут переключатель для фотки
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Показывать фото',
                      style: TextStyle(fontSize: 16),
                    ),
                    Switch(
                      value: state.settings.showPhotos,
                      onChanged: (value) {
                        context.read<SettingsBloc>().add(TogglePhotos(value));
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                //тут фотку прописываем
                if (state.settings.showPhotos)
                  Center(
                    child: Image.asset(
                      'lib/photo/cat.png',
                      width: 800,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 800,
                          height: 300,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 8),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}