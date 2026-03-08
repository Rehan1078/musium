import 'package:get/get.dart';

class LibraryViewModel extends GetxController {

  var selectedFilterIndex = 0.obs;

  final List<String> filters = [
    "Folders",
    "Playlists",
    "Artists",
    "Albums",
    "Podcasts"
  ];

  final List<Map<String, String>> libraryItems = [
    {
      "title": "Conan Gray",
      "subtitle": "Artist",
      "image": "assets/images/image1.png"
    },
    {
      "title": "3:00am vibes",
      "subtitle": "18 songs",
      "image": "assets/images/image1.png"
    },
    {
      "title": "Wiped Out!",
      "subtitle": "The Neighbourhood",
      "image": "assets/images/image1.png"
    },
    {
      "title": "Extra Dynamic",
      "subtitle": "Updated Aug 10",
      "image": "assets/images/image1.png"
    }
  ];

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
  }
}