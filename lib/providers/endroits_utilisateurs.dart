import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:favorite_places/modele/endroit.dart';

class EndroitsUtilisateurs extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateurs() : super([]);

  void ajoutEndroit(String nom, File? image) {
    final nouveauEndroit = Endroit(nom: nom, image: image);
    state = [nouveauEndroit, ...state];
  }
}

final endroitsProvider =
    StateNotifierProvider<EndroitsUtilisateurs, List<Endroit>>(
      (ref) => EndroitsUtilisateurs(),
    );
