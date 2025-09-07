import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc()
      : super(ThemeState(isDarkTheme: false, username: "", nickname: "")) {
    on<ToggleTheme>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      final newValue = !state.isDarkTheme;
      await prefs.setBool('isDarkTheme', newValue);
      emit(state.copyWith(isDarkTheme: newValue));
    });

    on<ChangeName>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('username', event.name);
      emit(state.copyWith(username: event.name));
    });

    on<ChangeNickname>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('nickname', event.nickname);
      emit(state.copyWith(nickname: event.nickname));
    });

    on<LoadSettings>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      final theme = prefs.getBool('isDarkTheme') ?? false;
      final name = prefs.getString('username') ?? "";
      final nickname = prefs.getString('nickname') ?? "";
      emit(ThemeState(isDarkTheme: theme, username: name, nickname: nickname));
    });
  }
}