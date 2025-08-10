import 'package:uuid/uuid.dart';
import 'dart:io';

class Endroit {
  final String id;
  final String nom;
  final File? image;

  Endroit({required this.nom, this.image}) : id = const Uuid().v4();
}
