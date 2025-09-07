// settings_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../models/settings_model.dart';
import '../repositories/settings_repository.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository repository;

  SettingsBloc({required this.repository})
      : super(SettingsState(
    settings: SettingsModel(
      isDarkTheme: false,
      userName: '',
      showPhotos: false,
    ),
    isLoading: true,
  )) {
    on<LoadSettings>(_onLoadSettings);
    on<ToggleTheme>(_onToggleTheme);
    on<UpdateUserName>(_onUpdateUserName);
    on<TogglePhotos>(_onTogglePhotos);
  }

  Future<void> _onLoadSettings(
      LoadSettings event,
      Emitter<SettingsState> emit,
      ) async {
    try {
      final settings = await repository.loadSettings();
      emit(state.copyWith(
        settings: settings,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка загрузки настроек', isLoading: false));
    }
  }

  Future<void> _onToggleTheme(
      ToggleTheme event,
      Emitter<SettingsState> emit,
      ) async {
    try {
      final newSettings = state.settings.copyWith(isDarkTheme: event.isDarkTheme);
      await repository.saveSettings(newSettings);

      emit(state.copyWith(
        settings: newSettings,
      ));
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка сохранения темы'));
    }
  }

  Future<void> _onUpdateUserName(
      UpdateUserName event,
      Emitter<SettingsState> emit,
      ) async {
    try {
      final newSettings = state.settings.copyWith(userName: event.userName);
      await repository.saveSettings(newSettings);

      emit(state.copyWith(
        settings: newSettings,
      ));
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка сохранения имени'));
    }
  }

  Future<void> _onTogglePhotos(
      TogglePhotos event,
      Emitter<SettingsState> emit,
      ) async {
    try {
      final newSettings = state.settings.copyWith(showPhotos: event.showPhotos);
      await repository.saveSettings(newSettings);

      emit(state.copyWith(
        settings: newSettings,
      ));
    } catch (e) {
      emit(state.copyWith(error: 'Ошибка сохранения настроек фото'));
    }
  }
}