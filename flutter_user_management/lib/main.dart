import 'package:flutter/material.dart';
import 'package:flutter_user_management/screens/account_screen.dart';
import 'package:flutter_user_management/screens/login_screen.dart';
import 'package:flutter_user_management/screens/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  await Supabase.initialize(
      url: 'https://jlslxwdgldwrklqjwfer.supabase.co',
      anonKey:
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Impsc2x4d2RnbGR3cmtscWp3ZmVyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE2MzA3MjcsImV4cCI6MjA3NzIwNjcyN30.AROH1eR_O6Fzvunz2dmcgnMagiQ5Lhx9YXFWG3NDNMs');
  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
       theme: ThemeData.dark().copyWith(
        primaryColor: Colors.green,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.green,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.green,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/account': (context) => AccountScreen(),
      },
    );
  }
}