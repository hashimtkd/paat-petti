import 'package:flutter/widgets.dart';
import 'package:paat_petti/presentation/home/screen/home_screen.dart';
import 'package:paat_petti/presentation/library/screen/library_screen.dart';
import 'package:paat_petti/presentation/music/screen/music_screen.dart';
import 'package:paat_petti/presentation/search/screen/search_screen.dart';

class BottomNavController {
  static final BottomNavController _instance = BottomNavController._internal();

  factory BottomNavController() {
    return _instance;
  }

  BottomNavController._internal();
  int currentIndex = 0;

  List<Widget> screens = [
    const HomeScreen(),
    const MusicScreen(),
    const SearchScreen(),
    const LibraryScreen(),
  ];

  void changeScreen(int index) {
    currentIndex = index;
  }
}
