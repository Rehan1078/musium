import 'package:get/get.dart';

class FolderViewModel extends GetxController {
  var folderName = "".obs;
  var selectedSort = "Recently played".obs;

  @override
  void onInit() {
    super.onInit();
    // Get folder name from arguments if provided
    if (Get.arguments != null && Get.arguments is String) {
      folderName.value = Get.arguments;
    } else {
      folderName.value = "Moods";
    }
  }

  final playlists = [
    {"name": "current favorites", "count": "20 songs", "image": "assets/images/recent1.png"},
    {"name": "3:00am vibes", "count": "18 songs", "image": "assets/images/image1.png"},
    {"name": "Lofi Loft", "count": "63 songs", "image": "assets/images/image2.png"},
    {"name": "rain on my window", "count": "32 songs", "image": "assets/images/chillmix.png"},
    {"name": "Anime OSTs", "count": "20 songs", "image": "assets/images/anime.png"},
  ].obs;
}
