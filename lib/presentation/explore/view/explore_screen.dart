import 'package:flutter/material.dart';
import 'package:musium/core/theme/colors/app_colors.dart';
import '../viewmodel/explore_view_model.dart';
import '../widgets/genre_card.dart';

class ExploreScreen extends StatelessWidget {

  final ExploreViewModel vm = ExploreViewModel();

  ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const SizedBox(height: 20),

                const Text(
                  "Search",
                  style: TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Songs, Artists, Podcasts & More",
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Your Top Genres",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: vm.topGenres.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2,
                  ),

                  itemBuilder: (context, index) {

                    final item = vm.topGenres[index];

                    return GenreCard(
                      title: item["title"],
                      image: item["image"],
                      color: Color(item["color"]),
                    );
                  },
                ),

                const SizedBox(height: 30),

                const Text(
                  "Browse All",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: vm.browseAll.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2,
                  ),

                  itemBuilder: (context, index) {

                    final item = vm.browseAll[index];

                    return GenreCard(
                      title: item["title"],
                      image: item["image"],
                      color: Color(item["color"]),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}