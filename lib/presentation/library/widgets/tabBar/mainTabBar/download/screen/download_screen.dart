import 'package:flutter/material.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/download/subTabBar/tabBars/sub_tab_bar.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/download/subTabBar/screens/album_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/download/subTabBar/screens/artist_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/download/subTabBar/screens/music_grid.dart';

class DownloadSection extends StatelessWidget {
  const DownloadSection({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const SubTabBarSection(),
          Expanded(
            child: TabBarView(
              children: [MusicGrid(), AlbumGrid(), ArtistGrid()],
            ),
          ),
        ],
      ),
    );
  }
}
