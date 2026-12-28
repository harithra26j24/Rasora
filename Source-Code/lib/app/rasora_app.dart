import 'package:flutter/material.dart';

import '../data/repository.dart';
import '../state/app_state.dart';
import '../screens/shell.dart';
import 'theme.dart';

class RasoraApp extends StatelessWidget {
  const RasoraApp({super.key, required this.state, required this.repository});

  final AppState state;
  final RasoraRepository repository;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => MaterialApp(
        title: 'Rasora',
        debugShowCheckedModeBanner: false,
        theme: RasoraTheme.light(),
        darkTheme: RasoraTheme.dark(),
        themeMode: state.themeMode,
        home: Shell(state: state, repository: repository),
      ),
    );
  }
}
