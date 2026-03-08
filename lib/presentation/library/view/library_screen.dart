import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodel/library_view_model.dart';
import '../widgets/add_playlist_tile.dart';
import '../widgets/filter_chip.dart';
import '../widgets/library_item_tile.dart';
import '../widgets/liked_songs_tile.dart';

class LibraryScreen extends StatelessWidget {

  LibraryScreen({super.key});

  final LibraryViewModel vm = Get.put(LibraryViewModel());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 20),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [

                  Text(
                    "Your Library",
                    style: TextStyle(
                      color: Colors.cyan,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Icon(Icons.search, color: Colors.white)
                ],
              ),

              const SizedBox(height: 20),

              /// FILTER CHIPS
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: vm.filters.length,

                  itemBuilder: (context, index) {

                    return Obx(() {

                      bool isSelected =
                          vm.selectedFilterIndex.value == index;

                      return FilterChipWidget(
                        label: vm.filters[index],
                        isSelected: isSelected,

                        onTap: () {
                          vm.selectFilter(index);
                        },
                      );
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// ADD PLAYLIST
              const AddPlaylistTile(),

              /// LIKED SONGS
              const LikedSongsTile(),

              const SizedBox(height: 10),

              /// RECENTLY PLAYED TITLE
              const Text(
                "Recently played",
                style: TextStyle(
                  color: Colors.cyan,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

              /// LIBRARY LIST
              Expanded(
                child: ListView.builder(
                  itemCount: vm.libraryItems.length,

                  itemBuilder: (context, index) {

                    final item = vm.libraryItems[index];

                    return LibraryItemTile(
                      title: item["title"]!,
                      subtitle: item["subtitle"]!,
                      image: item["image"]!,
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}