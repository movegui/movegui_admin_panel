import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movegui_admin_panel/config/env.dart';
import 'package:movegui_admin_panel/config/env_dev.dart';
import 'package:movegui_admin_panel/config/firebase_config.dart';
import 'package:movegui_admin_panel/firebase_options.dart';
import 'package:movegui_admin_panel/providers/dark_theme_provider.dart';
import 'package:movegui_admin_panel/services/register_services.dart';
import 'package:movegui_core/models/user/user_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox<UserModel>('user_box');
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final env = EnvDev();
  FirebaseUIAuth.configureProviders([
    EmailAuthProvider(),
// flutter run --flavor dev -t lib/main_dev.dart
    // ... other providers
  ]);
  initServices(env);
    await FirebaseConfig.init(env);

  runApp( MyApp(env: env,));
}

class MyApp extends StatefulWidget {

final Env env;
  const MyApp({super.key, required this.env , });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  DarkThemeProvider themeChangeProvider = DarkThemeProvider();
  final getIt = GetIt.instance;

  void getCurrentAppTheme() async {
    themeChangeProvider.setDarkTheme = await themeChangeProvider
        .darkThemePreference
        .getTheme();
  }

  @override
  void initState() {
    getCurrentAppTheme();
    super.initState();
  }

 // final Future<FirebaseApp> _initialization = Firebase.initializeApp();

  @override
  Widget build(BuildContext context) {
    return Text('test');
  }
}
