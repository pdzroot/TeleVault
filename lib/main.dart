import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF111C32),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool('onboarding_done') ?? false;
  final loggedIn = prefs.getBool('logged_in') ?? false;
  runApp(TeleVaultApp(onboardingDone: onboardingDone, loggedIn: loggedIn));
}

class TeleVaultApp extends StatelessWidget {
  final bool onboardingDone;
  final bool loggedIn;

  const TeleVaultApp({
    super.key,
    required this.onboardingDone,
    required this.loggedIn,
  });

  @override
  Widget build(BuildContext context) {
    Widget home;
    if (!onboardingDone) {
      home = const WelcomeScreen();
    } else if (!loggedIn) {
      home = const LoginScreen();
    } else {
      home = const MainShell();
    }
    return MaterialApp(
      title: 'TeleVault',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: home,
    );
  }
}
