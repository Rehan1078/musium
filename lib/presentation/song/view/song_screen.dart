import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/colors/app_colors.dart';
import '../../../../core/theme/text_styles/app_text_styles.dart';
import '../viewmodel/song_viewmodel.dart';

class SongScreen extends StatelessWidget {
  final SongViewModel vm = Get.put(SongViewModel());

  SongScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                /// Top Bar
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.expand_more, color: Colors.white, size: 35),
                      onPressed: () => Get.back(),
                    ),
                    Column(
                      children: [
                        Text(
                          "PLAYING FROM PLAYLIST:",
                          style: AppTextStyles.body.copyWith(
                            fontSize: 10,
                            color: Colors.white70,
                            letterSpacing: 1.2,
                          ),
                        ),
                        Row(
                          children: [
                            Obx(() => Text(
                                  vm.playlistName.value,
                                  style: AppTextStyles.body.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                )),
                            const Icon(Icons.arrow_drop_down, color: AppColors.primary),
                          ],
                        ),
                      ],
                    ),
                    const Icon(Icons.more_vert, color: Colors.white, size: 30),
                  ],
                ),

                const SizedBox(height: 40),

                /// Album Art
                Center(
                  child: Obx(() => Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        height: MediaQuery.of(context).size.width * 0.85,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(vm.albumArt.value),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )),
                ),

                const SizedBox(height: 40),

                /// Song Title & Artist
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() => Text(
                              vm.songTitle.value,
                              style: AppTextStyles.heading.copyWith(
                                fontSize: 32,
                                color: Colors.white,
                              ),
                            )),
                        Obx(() => Text(
                              vm.artistName.value,
                              style: AppTextStyles.body.copyWith(
                                fontSize: 20,
                                color: Colors.white70,
                              ),
                            )),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.share_outlined, color: AppColors.primary, size: 28),
                        const SizedBox(width: 20),
                        Obx(() => GestureDetector(
                              onTap: vm.toggleLike,
                              child: Icon(
                                vm.isLiked.value ? Icons.favorite : Icons.favorite_border,
                                color: AppColors.primary,
                                size: 28,
                              ),
                            )),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Progress Bar
                Obx(() => SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 4,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        activeTrackColor: AppColors.primary,
                        inactiveTrackColor: Colors.white24,
                        thumbColor: Colors.white,
                        overlayColor: AppColors.primary.withOpacity(0.2),
                      ),
                      child: Slider(
                        value: vm.currentPosition.value,
                        max: vm.totalDuration.value,
                        onChanged: (val) => vm.currentPosition.value = val,
                      ),
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() => Text(
                            vm.formatDuration(vm.currentPosition.value),
                            style: const TextStyle(color: Colors.white60, fontSize: 12),
                          )),
                      Obx(() => Text(
                            vm.formatDuration(vm.totalDuration.value),
                            style: const TextStyle(color: Colors.white60, fontSize: 12),
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => IconButton(
                          icon: Icon(
                            Icons.shuffle,
                            color: vm.isShuffle.value ? AppColors.primary : Colors.white,
                          ),
                          onPressed: vm.toggleShuffle,
                        )),
                    const Icon(Icons.skip_previous, color: Colors.white, size: 45),
                    Obx(() => GestureDetector(
                          onTap: vm.togglePlay,
                          child: Container(
                            height: 75,
                            width: 75,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              vm.isPlaying.value ? Icons.pause : Icons.play_arrow,
                              color: Colors.black,
                              size: 45,
                            ),
                          ),
                        )),
                    const Icon(Icons.skip_next, color: Colors.white, size: 45),
                    const Icon(Icons.queue_music, color: Colors.white),
                  ],
                ),
                
                const SizedBox(height: 40),
                
                /// Lyrics Section (Simplified Preview)
                const Text(
                  "LYRICS",
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.cyan.withOpacity(0.8),
                        Colors.deepPurple.withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        "You never look at the sky\nCause you think it's too high",
                        style: AppTextStyles.body.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "You never look at the stars\nCause you think they're too far",
                        style: AppTextStyles.body.copyWith(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
