import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:slice/screens/auth/login.dart';
import 'package:slice/themes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 3. Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown, // Optional: allows upside-down portrait
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Slice',
      theme: appTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
