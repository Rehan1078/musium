import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/routenames.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../../library/widgets/library_item_tile.dart';
import '../viewmodel/playlist_viewmodel.dart';

class PlaylistScreen extends StatelessWidget {
  final PlaylistViewModel vm = Get.put(PlaylistViewModel());

  PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            /// Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.textPrimary,
                      size: 30,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Text(
                    'FROM "PLAYLISTS"',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Icon(
                    Icons.more_vert,
                    color: AppColors.textPrimary,
                    size: 30,
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    /// Playlist Image
                    Obx(() => Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: AssetImage(vm.playlistImage.value),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )),

                    const SizedBox(height: 30),

                    /// Playlist Title & Subtitle
                    Obx(() => Text(
                          vm.playlistName.value,
                          style: AppTextStyles.heading.copyWith(
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        )),
                    const SizedBox(height: 8),
                    Obx(() => Text(
                          vm.playlistSubtitle.value,
                          style: AppTextStyles.body.copyWith(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        )),

                    const SizedBox(height: 40),

                    /// Tracks List
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Obx(() => ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: vm.tracks.length,
                            itemBuilder: (context, index) {
                              final track = vm.tracks[index];

                              return LibraryItemTile(
                                title: track["title"]!,
                                subtitle: track["artist"],
                                imagePath: track["image"],
                                trailing: const Icon(
                                  Icons.more_vert,
                                  color: AppColors.textPrimary,
                                ),
                                onTap: () {
                                  Get.toNamed(AppRoutes.song, arguments: {
                                    "title": track["title"],
                                    "artist": track["artist"],
                                    "image": track["image"],
                                    "playlist": vm.playlistName.value,
                                  });
                                },
                              );
                            },
                          )),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
