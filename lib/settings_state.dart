part of 'settings_bloc.dart';

class SettingsState extends Equatable {
  final bool isDarkTheme;
  final String userName;

  const SettingsState({
    required this.isDarkTheme,
    required this.userName,
  });

  factory SettingsState.initial() =>
      const SettingsState(isDarkTheme: false, userName: '');

  SettingsState copyWith({
    bool? isDarkTheme,
    String? userName,
  }) {
    return SettingsState(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      userName: userName ?? this.userName,
    );
  }

  @override
  List<Object?> get props => [isDarkTheme, userName];
}
