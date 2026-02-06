import 'package:flutter/material.dart';
import 'package:flutterapp/data/constants.dart';
import 'package:flutterapp/data/notifiers.dart';
import 'package:flutterapp/views/pages/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}


//statefull - this can refresh
//stateless - this can't refresh
//setState - to refresh

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    initThemeMode();
    super.initState();
    
  }


  void initThemeMode() async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final bool? isDarkKey = prefs.getBool(KConstants.isDarkKey);
      isDarkModeNotifier.value = isDarkKey  ?? false;

  }
  @override
  Widget build(BuildContext context) {
    return 
    ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, value, child) {
      return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness:value ? Brightness.light : Brightness.dark,
        ),
      ),
      home: WelcomePage(),
      );
    });
  }
}