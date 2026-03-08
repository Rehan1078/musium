import 'package:flutter/material.dart';

class AlbumCard extends StatelessWidget {

  final String image;

  const AlbumCard({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Image.asset(
        image,
        width: 180,
        height: 180,
        fit: BoxFit.cover,
      ),
    );
  }
}