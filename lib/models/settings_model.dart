// settings_model.dart
class SettingsModel {
  final bool isDarkTheme;
  final String userName;
  final bool showPhotos;

  SettingsModel({
    required this.isDarkTheme,
    required this.userName,
    required this.showPhotos,
  });

  SettingsModel copyWith({
    bool? isDarkTheme,
    String? userName,
    bool? showPhotos,
  }) {
    return SettingsModel(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      userName: userName ?? this.userName,
      showPhotos: showPhotos ?? this.showPhotos,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'isDarkTheme': isDarkTheme,
      'userName': userName,
      'showPhotos': showPhotos,
    };
  }

  factory SettingsModel.fromMap(Map<String, dynamic> map) {
    return SettingsModel(
      isDarkTheme: map['isDarkTheme'] ?? false,
      userName: map['userName'] ?? '',
      showPhotos: map['showPhotos'] ?? false,
    );
  }
}