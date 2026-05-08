import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app/env_config.dart';
import 'app/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize DotEnv (TapReply Specific)
  await EnvConfig.init();

  // Initialize Dependency Injection
  await di.init();

  // final appRouter = di.sl<AppRouter>();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // const MyApp({super.key, required this.appRouter});
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Dummy provider placeholder to respect Strict Clean Architecture
        // Replace with actual Blocs later
        BlocProvider<DummyBloc>(create: (_) => DummyBloc()),
      ],
      child: MaterialApp(
        title: 'TapReply',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const Scaffold(
          body: Center(
            child: Text('TapReply Core Foundation is Initialized.'),
          ),
        ),
      ),
    );
  }
}

// Temporary to satisfy MultiBlocProvider without errors until real features are made.
class DummyBloc extends Cubit<int> { DummyBloc() : super(0); }
