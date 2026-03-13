import 'package:flutter/material.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/favourite/subTabBar/screens/album_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/favourite/subTabBar/screens/artist_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/favourite/subTabBar/screens/music_grid.dart';
import 'package:paat_petti/presentation/library/widgets/tabBar/mainTabBar/favourite/subTabBar/tabBars/sub_tab_bar.dart';

class FavouriteSection extends StatelessWidget {
  const FavouriteSection({super.key});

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
