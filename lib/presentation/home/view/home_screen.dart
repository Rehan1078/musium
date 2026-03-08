import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:musium/core/theme/colors/app_colors.dart';

import '../viewmodel/home_viewmodel.dart';
import '../widgets/album_card.dart';
import '../widgets/category_tile.dart';
import '../widgets/mix_card.dart';
import '../widgets/section_title.dart';


class HomeScreen extends StatelessWidget {

  HomeScreen({super.key});

  final vm = Get.put(HomeViewModel());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ListView(
            children: [

              /// HEADER
              Row(
                children: [

                  const CircleAvatar(radius: 20),

                  const SizedBox(width: 12),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Welcome back !",
                        style: TextStyle(color: Colors.white),
                      ),
                      Obx(() => Text(
                        vm.userName.value,
                        style: const TextStyle(color: Colors.grey),
                      ))
                    ],
                  ),

                  const Spacer(),

                  const Icon(Icons.bar_chart, color: Colors.white),
                  const SizedBox(width: 14),
                  const Icon(Icons.notifications_none, color: Colors.white),
                  const SizedBox(width: 14),
                  const Icon(Icons.settings, color: Colors.white),
                ],
              ),

              /// CONTINUE LISTENING
              const SectionTitle(title: "Continue Listening"),

              Obx(() => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: vm.continueListening.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 2.7,
                ),
                itemBuilder: (context, index) {

                  final item = vm.continueListening[index];

                  return CategoryTile(
                    title: item["title"]!,
                    image: item["image"]!,
                  );
                },
              )),

              /// TOP MIXES
              const SectionTitle(title: "Your Top Mixes"),

              Obx(() => SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: vm.topMixes.length,
                  itemBuilder: (context, index) {

                    final mix = vm.topMixes[index];

                    return MixCard(
                      title: mix["title"]!,
                      image: mix["image"]!,
                    );
                  },
                ),
              )),

              /// RECENT
              const SectionTitle(
                title: "Based on your recent listening",
              ),

              Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: vm.recentListening
                    .map((item) => AlbumCard(image: item["image"]!))
                    .toList(),
              )),
            ],
          ),
        ),
      ),
    );
  }
}