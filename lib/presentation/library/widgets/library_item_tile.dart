import 'package:flutter/material.dart';

class LibraryItemTile extends StatelessWidget {

  final String title;
  final String subtitle;
  final String image;

  const LibraryItemTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          image,
          height: 55,
          width: 55,
          fit: BoxFit.cover,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),

      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: Colors.white60,
          fontSize: 13,
        ),
      ),
    );
  }
}