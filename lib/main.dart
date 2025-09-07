import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/theme_bloc.dart';
import 'bloc/theme_event.dart';
import 'bloc/theme_state.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeBloc()..add(LoadSettings()),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            theme: state.isDarkTheme ? ThemeData.dark() : ThemeData.light(),
            home: const SettingsScreen(),
          );
        },
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _nicknameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _nicknameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nicknameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ThemeBloc>();

    return Scaffold(
      appBar: AppBar(title: const Text('Настройки')),
      body: MultiBlocListener(
        listeners: [
          BlocListener<ThemeBloc, ThemeState>(
            listenWhen: (prev, curr) => prev.username != curr.username,
            listener: (context, state) {
              if (_nameController.text != state.username) {
                _nameController.value = TextEditingValue(
                  text: state.username,
                  selection: TextSelection.collapsed(offset: state.username.length),
                );
              }
            },
          ),
          BlocListener<ThemeBloc, ThemeState>(
            listenWhen: (prev, curr) => prev.nickname != curr.nickname,
            listener: (context, state) {
              if (_nicknameController.text != state.nickname) {
                _nicknameController.value = TextEditingValue(
                  text: state.nickname,
                  selection: TextSelection.collapsed(offset: state.nickname.length),
                );
              }
            },
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Тёмная тема'),
                  BlocBuilder<ThemeBloc, ThemeState>(
                    buildWhen: (p, c) => p.isDarkTheme != c.isDarkTheme,
                    builder: (context, state) {
                      return Switch(
                        value: state.isDarkTheme,
                        onChanged: (_) => bloc.add(ToggleTheme()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Введите своё имя',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => bloc.add(ChangeName(val)),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _nicknameController,
                decoration: const InputDecoration(
                  labelText: 'Введите Никнейм',
                  border: OutlineInputBorder(),
                ),
                onChanged: (val) => bloc.add(ChangeNickname(val)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
