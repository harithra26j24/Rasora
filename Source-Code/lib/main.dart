import 'package:flutter/material.dart';

import 'app/rasora_app.dart';
import 'data/repository.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = AppState();
  await state.load();
  runApp(RasoraApp(state: state, repository: const RasoraRepository()));
}
