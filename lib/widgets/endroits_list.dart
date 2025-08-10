import 'package:flutter/material.dart';
import 'package:favorite_places/modele/endroit.dart';
import 'package:favorite_places/vue/endroit_detail.dart';

class EndroitsList extends StatelessWidget {
  const EndroitsList({super.key, required this.endroits});

  final List<Endroit> endroits;

  @override
  Widget build(BuildContext context) {
    if (endroits.isEmpty) {
      return const Center(child: Text('Aucun endroit pour le moment.'));
    }

    return ListView.builder(
      itemCount: endroits.length,
      itemBuilder: (ctx, index) => ListTile(
        leading: CircleAvatar(
          backgroundImage: endroits[index].image != null
              ? FileImage(endroits[index].image!)
              : const AssetImage('assets/placeholder.png') as ImageProvider,
        ),
        title: Text(endroits[index].nom),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => EndroitDetail(endroit: endroits[index]),
          ),
        ),
      ),
    );
  }
}
