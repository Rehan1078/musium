import 'package:get/get.dart';

class HomeViewModel extends GetxController {

  final userName = "chandrama".obs;

  final continueListening = [
    {"title": "Coffee & Jazz", "image": "assets/images/jazz.png"},
    {"title": "Top New Songs", "image": "assets/images/newsong.png"},
    {"title": "Anything Goes", "image": "assets/images/anything.png"},
    {"title": "Anime OSTs", "image": "assets/images/anime.png"},
    {"title": "Harry's House", "image": "assets/images/harry.png"},
    {"title": "Lo-Fi Beats", "image": "assets/images/lofi.png"},
  ].obs;

  final topMixes = [
    {"title": "Pop Mix", "image": "assets/images/popmix.png"},
    {"title": "Chill Mix", "image": "assets/images/chillmix.png"},
    {"title": "kpop Mix", "image": "assets/images/kpop.png"}

  ].obs;

  final recentListening = [
    {"image": "assets/images/recent1.png"},
    {"image": "assets/images/recent2.png"},
  ].obs;
}