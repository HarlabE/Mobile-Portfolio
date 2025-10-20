import 'package:flutter/material.dart';

import 'package:portfolio/splash_screen.dart';
import 'package:portfolio/theme_provider.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),

      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedTheme(
      data: ThemeProvider().themeData,
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: Provider.of<ThemeProvider>(context).themeData,
        home: SplashScreen(),
      ),
    );
  }
}
