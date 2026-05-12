// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter_alice/alice.dart';
import 'package:provider/provider.dart';
import 'src/providers/user_provider.dart';
import 'src/screens/home_screen.dart';
import 'package:overlay_support/overlay_support.dart';

// Define a navigator key
final navigatorKey = GlobalKey<NavigatorState>();

// Create Alice with the navigator key
final alice = Alice(navigatorKey: navigatorKey);
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: OverlaySupport(
        child: MaterialApp(
          navigatorKey: navigatorKey,
          title: 'Users Demo',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          ),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
