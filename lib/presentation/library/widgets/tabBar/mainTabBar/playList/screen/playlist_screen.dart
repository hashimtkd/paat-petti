import 'package:flutter/material.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/playList/subTabBar/tabBars/sub_tab_bar.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/playList/subTabBar/screens/album_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/playList/subTabBar/screens/artist_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/playList/subTabBar/screens/music_grid.dart';

class PlaylistSection extends StatelessWidget {
  const PlaylistSection({super.key});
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
