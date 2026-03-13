import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/download/screen/download_screen.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/favourite/screen/favourote_screen.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/playList/screen/playlist_screen.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/tabBar/main_tab_bar.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.library,
          style: TextStyle(color: AppColors.secondaryTextColor).medium.size(18),
        ),
        centerTitle: true,
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            const MainTabBarSection(),
            Expanded(
              child: TabBarView(
                children: [
                  const FavouriteSection(),
                  const DownloadSection(),
                  const PlaylistSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
