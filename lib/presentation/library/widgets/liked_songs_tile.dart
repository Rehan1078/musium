import 'package:flutter/material.dart';

class LikedSongsTile extends StatelessWidget {

  const LikedSongsTile({super.key});

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: const CircleAvatar(
        radius: 26,
        backgroundColor: Colors.cyan,
        child: Icon(Icons.favorite_border, color: Colors.black),
      ),

      title: const Text(
        "Your Liked Songs",
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}