import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Enable full screen mode
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Taller Movies',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF4081),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Morn',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w700,
            color: Color(0xFF212121),
          ),
          displayMedium: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w700,
            color: Color(0xFF212121),
          ),
          displaySmall: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w600,
            color: Color(0xFF212121),
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w600,
            color: Color(0xFF212121),
          ),
          titleLarge: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w600,
            color: Color(0xFF212121),
          ),
          bodyLarge: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w400,
            color: Color(0xFF212121),
          ),
          bodyMedium: TextStyle(
            fontFamily: 'Morn',
            fontWeight: FontWeight.w400,
            color: Color(0xFF9E9E9E),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
