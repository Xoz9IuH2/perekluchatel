// settings_event.dart
part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class LoadSettings extends SettingsEvent {}

class ToggleTheme extends SettingsEvent {
  final bool isDarkTheme;

  const ToggleTheme(this.isDarkTheme);

  @override
  List<Object> get props => [isDarkTheme];
}

class UpdateUserName extends SettingsEvent {
  final String userName;

  const UpdateUserName(this.userName);

  @override
  List<Object> get props => [userName];
}

class TogglePhotos extends SettingsEvent {
  final bool showPhotos;

  const TogglePhotos(this.showPhotos);

  @override
  List<Object> get props => [showPhotos];
}