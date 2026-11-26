import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app/app.dart';
import 'app/di/injection.dart';
import 'core/utils/app_bloc_observer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup dependency injection
  await initDependencies();

  // Setup BLoC observer for logging transitions and errors
  Bloc.observer = AppBlocObserver();

  runApp(const App());
}
