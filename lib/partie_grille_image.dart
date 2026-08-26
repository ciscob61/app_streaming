import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import 'identification_streaming.dart';

class partieGrilleImage extends StatelessWidget {
  const partieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 160,
      minSpacing: 12,
      children: const [
        IdentificationStreaming(
          tagStream: 'Documentaires',
          imageStream: 'assets/images/documentaires.jpg',
          NomStream: 'Documentaires',
          ChaineRadio: 'Radio 4',
        ),
        IdentificationStreaming(
          tagStream: 'Tendances Mode',
          imageStream: 'assets/images/mode.jpg',
          NomStream: 'Tendances Mode',
          ChaineRadio: 'Radio 3',
        ),
        IdentificationStreaming(
          tagStream: 'Enquetes Criminelles',
          imageStream: 'assets/images/criminel.jpg',
          NomStream: 'Enquêtes Criminelles',
          ChaineRadio: 'Radio 2',
        ),
        IdentificationStreaming(
          tagStream: 'Match de Foot',
          imageStream: 'assets/images/foot.jpg',
          NomStream: 'Match de Foot',
          ChaineRadio: 'Radio 5',
        ),
        IdentificationStreaming(
          tagStream: 'Streaming Meteo',
          imageStream: 'assets/images/meteo.jpg',
          NomStream: 'Streaming Météo',
          ChaineRadio: 'Radio 1',
        ),
        IdentificationStreaming(
          tagStream: 'Que des news',
          imageStream: 'assets/images/news.jpg',
          NomStream: 'Que des news',
          ChaineRadio: 'Radio 4',
        ),
      ],
    );
  }
}