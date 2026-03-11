import 'package:get/get.dart';

class LibraryViewModel extends GetxController {

  var selectedFilterIndex = 0.obs;
  var selectedSort = "Recently played".obs;

  final filters = [
    "Folders",
    "Playlists",
    "Artists",
    "Albums",
    "Podcasts & Shows"
  ];

  /// Artists data
  final artists = [
    {"name": "Conan Gray", "image": "assets/images/recent1.png"},
    {"name": "Chase Atlantic", "image": "assets/images/recent2.png"},
    {"name": "beabadoobee", "image": "assets/images/image1.png"},
    {"name": "New Jeans", "image": "assets/images/image2.png"},
    {"name": "keshi", "image": "assets/images/jazz.png"},
  ].obs;

  /// Albums data
  final albums = [
    {"title": "Superache", "artist": "Conan Gray", "image": "assets/images/recent1.png"},
    {"title": "DAWN FM", "artist": "The Weeknd", "image": "assets/images/image1.png"},
    {"title": "Planet Her", "artist": "Doja Cat", "image": "assets/images/image2.png"},
    {"title": "Wiped Out!", "artist": "The Neighbourhood", "image": "assets/images/chillmix.png"},
    {"title": "Bloom", "artist": "Troye Sivan", "image": "assets/images/popmix.png"},
  ].obs;

  /// Playlists data
  final playlists = [
    {"name": "Superache", "artist": "Conan Gray", "image": "assets/images/recent1.png"},
    {"name": "DAWN FM", "artist": "The Weeknd", "image": "assets/images/image1.png"},
    {"name": "Planet Her", "artist": "Doja Cat", "image": "assets/images/image2.png"},
    {"name": "Wiped Out!", "artist": "The Neighbourhood", "image": "assets/images/chillmix.png"},
    {"name": "Bloom", "artist": "Troye Sivan", "image": "assets/images/popmix.png"},
  ].obs;

  /// Podcasts data
  final podcasts = [
    {"name": "Anything Goes", "info": "Updated Aug 31 • Emma Chamberlain", "image": "assets/images/anything.png"},
    {"name": "Ask Me Another", "info": "Updated Aug 18 • NPR Studios", "image": "assets/images/image2.png"},
    {"name": "Baking a Mystery", "info": "Updated Aug 21 • Stephanie Soo", "image": "assets/images/image1.png"},
    {"name": "Extra Dynamic", "info": "Updated Aug 10 • ur mom ashley", "image": "assets/images/anime.png"},
    {"name": "Teenager Therapy", "info": "Updated Aug 21 • iHeart Studios", "image": "assets/images/lofi.png"},
  ].obs;

  /// Folders data
  final folders = [
    {"name": "moods", "count": "11 playlists"},
    {"name": "blends", "count": "8 playlists"},
    {"name": "favs", "count": "14 playlists"},
    {"name": "random?", "count": "10 playlists"},
  ].obs;

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
    // Reset or update sort based on filter if needed
    if (index == 0 || index == 2) {
      selectedSort.value = "Recently played";
    } else if (index == 1 || index == 3) {
      selectedSort.value = "Recently added";
    } else {
      selectedSort.value = "A - Z";
    }
  }
}