import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/routenames.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../viewmodel/library_view_model.dart';
import '../widgets/library_action_tile.dart';
import '../widgets/library_filter_bar.dart';
import '../widgets/library_item_tile.dart';
import '../widgets/library_sort_row.dart';

class LibraryScreen extends StatelessWidget {
  final LibraryViewModel vm = Get.put(LibraryViewModel());

  LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// Header
              Row(
                children: [
                  Image.asset(
                    'assets/icons/musium.png',
                    height: 35,
                    width: 35,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Your Library",
                    style: AppTextStyles.heading.copyWith(
                      color: AppColors.primary,
                      fontSize: 28,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.search, color: AppColors.textPrimary, size: 28),
                ],
              ),

              const SizedBox(height: 25),

              /// Filters
              LibraryFilterBar(),

              const SizedBox(height: 10),

              /// Dynamic Content
              Expanded(
                child: Obx(() {
                  final index = vm.selectedFilterIndex.value;
                  final sort = vm.selectedSort.value;

                  switch (index) {
                    case 0:
                      return _buildFolders(sort);
                    case 1:
                      return _buildPlaylists(sort);
                    case 2:
                      return _buildArtists(sort);
                    case 3:
                      return _buildAlbums(sort);
                    case 4:
                      return _buildPodcasts(sort);
                    default:
                      return const SizedBox();
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }



  Widget _buildFolders(String sort) {
    return Column(
      children: [
        LibraryActionTile(
          title: "Add New Playlist",
          icon: Icons.add,
          onTap: () {},
        ),
        const SizedBox(height: 12),
        LibraryActionTile(
          title: "Your Liked Songs",
          icon: Icons.favorite_border,
          onTap: () {},
        ),
        LibrarySortRow(sortType: sort),
        Expanded(
          child: ListView.builder(
            itemCount: vm.folders.length,
            itemBuilder: (context, index) {
              final folder = vm.folders[index];
              return LibraryItemTile(
                title: folder["name"]!,
                subtitle: folder["count"],
                icon: Icons.folder,
                onTap: () {
                  Get.toNamed(AppRoutes.folder, arguments: folder["name"]);
                },
              );
            },
          ),
        ),
      ],
    );
  }


  Widget _buildPlaylists(String sort) {
    return Column(
      children: [
        LibraryActionTile(
          title: "Your Liked Playlists",
          icon: Icons.favorite_border,
          onTap: () {},
        ),
        LibrarySortRow(sortType: sort),
        Expanded(
          child: ListView.builder(
            itemCount: vm.playlists.length,
            itemBuilder: (context, index) {
              final playlist = vm.playlists[index];
              return LibraryItemTile(
                title: playlist["name"]!,
                subtitle: playlist["artist"],
                imagePath: playlist["image"],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildArtists(String sort) {
    return Column(
      children: [
        LibrarySortRow(sortType: sort),
        Expanded(
          child: ListView.builder(
            itemCount: vm.artists.length,
            itemBuilder: (context, index) {
              final artist = vm.artists[index];
              return LibraryItemTile(
                title: artist["name"]!,
                imagePath: artist["image"],
                isCircular: true,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAlbums(String sort) {
    return Column(
      children: [
        LibraryActionTile(
          title: "Your Liked Albums",
          icon: Icons.favorite_border,
          onTap: () {},
        ),
        LibrarySortRow(sortType: sort),
        Expanded(
          child: ListView.builder(
            itemCount: vm.albums.length,
            itemBuilder: (context, index) {
              final album = vm.albums[index];
              return LibraryItemTile(
                title: album["title"]!,
                subtitle: album["artist"],
                imagePath: album["image"],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPodcasts(String sort) {
    return Column(
      children: [
        LibraryActionTile(
          title: "Your Liked Podcasts",
          icon: Icons.favorite_border,
          onTap: () {},
        ),
        LibrarySortRow(sortType: sort),
        Expanded(
          child: ListView.builder(
            itemCount: vm.podcasts.length,
            itemBuilder: (context, index) {
              final podcast = vm.podcasts[index];
              return LibraryItemTile(
                title: podcast["name"]!,
                subtitle: podcast["info"],
                imagePath: podcast["image"],
              );
            },
          ),
        ),
      ],
    );
  }
}