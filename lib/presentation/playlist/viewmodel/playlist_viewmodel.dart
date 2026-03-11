import 'package:get/get.dart';

class PlaylistViewModel extends GetxController {
  var playlistName = "".obs;
  var playlistSubtitle = "".obs;
  var playlistImage = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map) {
      playlistName.value = Get.arguments["name"] ?? "Playlist";
      playlistSubtitle.value = Get.arguments["subtitle"] ?? "";
      playlistImage.value = Get.arguments["image"] ?? "assets/images/image2.png";
    } else {
      playlistName.value = "Lofi Loft";
      playlistSubtitle.value = "soft, chill, dreamy, lo-fi beats";
      playlistImage.value = "assets/images/image2.png";
    }
  }

  final tracks = [
    {"title": "grainy days", "artist": "moody.", "image": "assets/images/recent1.png"},
    {"title": "Coffee", "artist": "Kainbeats", "image": "assets/images/image2.png"},
    {"title": "raindrops", "artist": "rainyyxx", "image": "assets/images/image1.png"},
    {"title": "Tokyo", "artist": "SmYang", "image": "assets/images/lofi.png"},
    {"title": "Lullaby", "artist": "iamfinenow", "image": "assets/images/chillmix.png"},
    {"title": "Hazel Eyes", "artist": "moody.", "image": "assets/images/anime.png"},
  ].obs;
}
