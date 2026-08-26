import 'dart:math';
import 'package:flutter/material.dart';

class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String NomStream;
  final String ChaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.NomStream,
    required this.ChaineRadio,
  });

  // Génère une liste de diffusions aléatoires (numéro + date)
  List<Map<String, String>> _genererDiffusions() {
    final random = Random();
    final diffusions = <Map<String, String>>[];

    for (int i = 1; i <= 5; i++) {
      final annee = 2023 + random.nextInt(2); // 2023 ou 2024
      final mois = 1 + random.nextInt(12);
      final jour = 1 + random.nextInt(28);
      final dateFormatee =
          '$annee-${mois.toString().padLeft(2, '0')}-${jour.toString().padLeft(2, '0')}';

      diffusions.add({
        'numero': 'Diffusion $i',
        'date': dateFormatee,
      });
    }

    // On les mélange pour un rendu "aléatoire" comme dans la maquette
    diffusions.shuffle();
    return diffusions;
  }

  @override
  Widget build(BuildContext context) {
    final diffusions = _genererDiffusions();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: const Color(0xFF6C167F),
            iconTheme: const IconThemeData(color: Colors.white),
            actions: const [
              Icon(Icons.favorite_border, color: Colors.white),
              SizedBox(width: 12),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              color: const Color(0xFF6C167F),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    NomStream,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    ChaineRadio,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final diffusion = diffusions[index];
                return ListTile(
                  title: Text(diffusion['numero']!),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.volume_up),
                        onPressed: () {},
                      ),
                      Text('Date: ${diffusion['date']}'),
                    ],
                  ),
                );
              },
              childCount: diffusions.length,
            ),
          ),
        ],
      ),
    );
  }
}