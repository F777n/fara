part of 'settings_bloc.dart';

abstract class SettingsEvent {}

class LoadSettings extends SettingsEvent {}

class ChangeTheme extends SettingsEvent {
  final bool isDarkTheme;

  ChangeTheme(this.isDarkTheme);
}

class ChangeName extends SettingsEvent {
  final String name;

  ChangeName(this.name);
}
