import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/services/player_service.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_bloc.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_event.dart';
import 'package:paat_petti/presentation/player/bloc/player_bloc.dart';
import 'package:paat_petti/presentation/player/bloc/player_event.dart';
import 'package:paat_petti/presentation/player/bloc/player_state.dart';

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: PlayerService.player.playerStateStream,
      builder: (context, snapshot) {
        if (PlayerService.currentTitle == null) {
          return SizedBox();
        }

        return Container(
          height: 60,
          color: Colors.black,
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: BlocConsumer<PlayerBloc, PlayerState>(
            builder: (context, state) {
              if (state is PlayerLoadingState) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Loading...",
                      style: TextStyle(color: AppColors.textColor),
                    ),
                    CircularProgressIndicator(),
                  ],
                );
              }

              if (state is PlayerPlayingState) {
                return Row(
                  children: [
                    Expanded(
                      child: Text(
                        PlayerService.currentTitle!,
                        style: TextStyle(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.pause, color: Colors.white),
                      onPressed: () {
                        context.read<PlayerBloc>().add(
                          PauseSongEvent(
                            songUrl: PlayerService.currentSongUrl!,
                          ),
                        );
                      },
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<BottomNavBloc>().add(
                          BottomNavTabChangeEvent(index: 1),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward,
                        color: AppColors.iconButtonColor,
                      ),
                    ),
                  ],
                );
              }

              if (state is PlayerPausedState) {
                return Row(
                  children: [
                    Expanded(
                      child: Text(
                        PlayerService.currentTitle!,
                        style: TextStyle(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.play_arrow, color: Colors.white),
                      onPressed: () {
                        context.read<PlayerBloc>().add(
                          PlaySongEvent(
                            songUrl: PlayerService.currentSongUrl!,
                            title: PlayerService.currentTitle!,
                            albumImage: PlayerService.currentAlbumImage,
                          ),
                        );
                      },
                    ),
                  ],
                );
              }
              return SizedBox();
            },
            listener: (context, state) {},
          ),
        );
      },
    );
  }
}
