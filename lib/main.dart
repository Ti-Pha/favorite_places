import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Import Riverpod
import 'package:favorite_places/vue/endroitsinterface.dart';

void main() {
  runApp(
    // 1. Enveloppez toute l'application avec ProviderScope
    const ProviderScope(
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des endroits favoris',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const EndroitsInterface(),
      debugShowCheckedModeBanner: false, // Optionnel : désactive la bannière de debug
    );
  }
}