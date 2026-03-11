import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/routenames.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../../library/widgets/library_action_tile.dart';
import '../../library/widgets/library_item_tile.dart';
import '../../library/widgets/library_sort_row.dart';
import '../viewmodel/folder_viewmodel.dart';

class FolderScreen extends StatelessWidget {
  final FolderViewModel vm = Get.put(FolderViewModel());

  FolderScreen({super.key});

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
                  const SizedBox(width: 15),
                  Obx(() => Text(
                    vm.folderName.value,
                    style: AppTextStyles.heading.copyWith(
                      fontSize: 28,
                    ),
                  )),
                ],
              ),

              const SizedBox(height: 25),

              /// Sort By
              Obx(() => LibrarySortRow(sortType: vm.selectedSort.value)),

              const SizedBox(height: 10),

              /// Dynamic Content
              Expanded(
                child: ListView(
                  children: [
                    LibraryActionTile(
                      title: "Add New Playlist",
                      icon: Icons.add,
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    Obx(() => ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: vm.playlists.length,
                      itemBuilder: (context, index) {
                        final playlist = vm.playlists[index];
                        return LibraryItemTile(
                          title: playlist["name"]!,
                          subtitle: playlist["count"],
                          imagePath: playlist["image"],
                          onTap: () {
                            Get.toNamed(AppRoutes.playlist, arguments: {
                              "name": playlist["name"],
                              "subtitle": playlist["count"],
                              "image": playlist["image"],
                            });
                          },
                        );
                      },
                    )),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
