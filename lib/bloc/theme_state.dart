class ThemeState {
  final bool isDarkTheme;
  final String username;
  final String nickname;

  ThemeState({
    required this.isDarkTheme,
    required this.username,
    required this.nickname,
  });

  ThemeState copyWith({bool? isDarkTheme, String? username, String? nickname}) {
    return ThemeState(
      isDarkTheme: isDarkTheme ?? this.isDarkTheme,
      username: username ?? this.username,
      nickname: nickname ?? this.nickname,
    );
  }
}