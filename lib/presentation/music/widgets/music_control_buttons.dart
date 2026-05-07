import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/services/player_service.dart';
import 'package:paat_petti/presentation/player/bloc/player_bloc.dart';
import 'package:paat_petti/presentation/player/bloc/player_event.dart';
import 'package:paat_petti/presentation/player/bloc/player_state.dart';

class MusicControlButtons extends StatelessWidget {
  const MusicControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shuffle, color: AppColors.textColor, size: 28),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.skip_previous,
            color: AppColors.textColor,
            size: 35,
          ),
        ),
        CircleAvatar(
          radius: 35,
          backgroundColor: AppColors.primary,
          child: IconButton(
            onPressed: PlayerService.currentSongUrl == null
                ? null
                : () {
                    final playerBloc = BlocProvider.of<PlayerBloc>(context);
                    final currentState = playerBloc.state;

                    if (currentState is PlayerPlayingState) {
                      playerBloc.add(
                        PauseSongEvent(songUrl: currentState.songUrl),
                      );
                    } else {
                      if (PlayerService.currentSongUrl != null &&
                          PlayerService.currentTitle != null) {
                        playerBloc.add(
                          PlaySongEvent(
                            songUrl: PlayerService.currentSongUrl!,
                            title: PlayerService.currentTitle!,
                            albumImage: PlayerService.currentAlbumImage,
                          ),
                        );
                      }
                    }
                  },
            icon: BlocBuilder<PlayerBloc, PlayerState>(
              builder: (context, state) {
                if (state is PlayerPlayingState) {
                  return const Icon(
                    Icons.pause,
                    color: AppColors.textColor,
                    size: 35,
                  );
                }

                if (state is PlayerPausedState) {
                  return const Icon(
                    Icons.play_arrow,
                    color: AppColors.textColor,
                    size: 35,
                  );
                }

                return const Icon(
                  Icons.play_arrow,
                  color: AppColors.textColor,
                  size: 35,
                );
              },
            ),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.skip_next,
            color: AppColors.textColor,
            size: 35,
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.repeat, color: AppColors.textColor, size: 28),
        ),
      ],
    );
  }
}
