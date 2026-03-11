import 'package:get/get.dart';

class SongViewModel extends GetxController {
  var songTitle = "grainy days".obs;
  var artistName = "moody.".obs;
  var albumArt = "assets/images/recent1.png".obs;
  var playlistName = "Lofi Loft".obs;
  
  var isPlaying = true.obs;
  var currentPosition = 0.0.obs;
  var totalDuration = 163.0.obs; // 2:43 in seconds
  var isLiked = false.obs;
  var isShuffle = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is Map) {
      songTitle.value = Get.arguments["title"] ?? "grainy days";
      artistName.value = Get.arguments["artist"] ?? "moody.";
      albumArt.value = Get.arguments["image"] ?? "assets/images/recent1.png";
      playlistName.value = Get.arguments["playlist"] ?? "Lofi Loft";
    }
  }

  void togglePlay() => isPlaying.value = !isPlaying.value;
  void toggleLike() => isLiked.value = !isLiked.value;
  void toggleShuffle() => isShuffle.value = !isShuffle.value;

  String formatDuration(double seconds) {
    int minutes = (seconds / 60).floor();
    int remainingSeconds = (seconds % 60).floor();
    return "$minutes:${remainingSeconds.toString().padLeft(2, '0')}";
  }
}
