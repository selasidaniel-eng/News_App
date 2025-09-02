import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_reader/providers/theme_provider.dart';
import 'package:news_reader/screens/interests_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'News Reader',
            theme: themeProvider.getTheme(),
            home: const InterestsScreen(),
          );
        },
      ),
    );
  }
}
