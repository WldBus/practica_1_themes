abstract class ThemeEvent {}

class ToggleTheme extends ThemeEvent {}

class ChangeName extends ThemeEvent {
  final String name;
  ChangeName(this.name);
}

class ChangeNickname extends ThemeEvent {
  final String nickname;
  ChangeNickname(this.nickname);
}

class LoadSettings extends ThemeEvent {}