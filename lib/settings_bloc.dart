import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  static const String _themeKey = 'theme_is_dark';
  static const String _nameKey = 'user_name';

  SettingsBloc() : super(SettingsState.initial()) {
    on<LoadSettings>(_onLoad);
    on<ChangeTheme>(_onChangeTheme);
    on<ChangeName>(_onChangeName);
  }

  Future<void> _onLoad(LoadSettings event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_themeKey) ?? false;
    final name = prefs.getString(_nameKey) ?? '';
    emit(state.copyWith(isDarkTheme: isDark, userName: name));
  }

  Future<void> _onChangeTheme(ChangeTheme event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, event.isDarkTheme);
    emit(state.copyWith(isDarkTheme: event.isDarkTheme));
  }

  Future<void> _onChangeName(ChangeName event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, event.name);
    emit(state.copyWith(userName: event.name));
  }
}
