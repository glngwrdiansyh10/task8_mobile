import 'package:flutter/material.dart';
import 'package:task8/models/theme_provider.dart';
import 'package:task8/models/user_provider.dart';  
import 'package:task8/screens/theme_setting.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),  
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, child) => MaterialApp(
          title: 'Theme Demo',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: theme.themode,
          debugShowCheckedModeBanner: false,
          home: ThemeSetting(),
        ),
      ),
    ),
  );
}
