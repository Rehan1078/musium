import 'package:flutter/material.dart';

class AddPlaylistTile extends StatelessWidget {

  const AddPlaylistTile({super.key});

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: const CircleAvatar(
        radius: 26,
        backgroundColor: Colors.cyan,
        child: Icon(Icons.add, color: Colors.black),
      ),

      title: const Text(
        "Add New Playlist",
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
        ),
      ),
    );
  }
}