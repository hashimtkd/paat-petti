import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/services/player_service.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/music/widgets/icon_buttons.dart';
import 'package:paat_petti/presentation/music/widgets/music_control_buttons.dart';
import 'package:paat_petti/presentation/music/widgets/music_headings.dart';
import 'package:paat_petti/presentation/music/widgets/music_image.dart';
import 'package:paat_petti/presentation/music/widgets/music_progress_bar.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          PlayerService.currentTitle ?? "Unknown Title",
          style: TextStyle(color: AppColors.secondaryTextColor).medium.size(18),
        ),
        centerTitle: true,
        actions: [
          MusicIconButton(onPressed: () {}, icon: Icons.playlist_add),
          MusicIconButton(onPressed: () {}, icon: Icons.download),
          MusicIconButton(onPressed: () {}, icon: Icons.favorite),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            MusicImage(
              image:
                  PlayerService.currentAlbumImage ??
                  "https://via.placeholder.com/224",
            ),
            MusicHeadings(heading: "Opehelia", artist: "Steven Price"),
            MusicProgressBar(),
            MusicControlButtons(),
          ],
        ),
      ),
    );
  }
}
