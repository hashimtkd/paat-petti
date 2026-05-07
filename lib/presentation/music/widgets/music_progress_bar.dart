import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/services/player_service.dart';
import 'package:paat_petti/presentation/player/bloc/player_bloc.dart';
import 'package:paat_petti/presentation/player/bloc/player_state.dart';

class MusicProgressBar extends StatelessWidget {
  const MusicProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: BlocBuilder<PlayerBloc, PlayerState>(
        builder: (BuildContext context, state) {
          Duration position = Duration.zero;
          Duration totalDuration = Duration.zero;

          if (state is PlayerPlayingState) {
            position = state.position ?? Duration.zero;
            totalDuration = state.totalDuration ?? Duration.zero;

            return ProgressBar(
              progress: position,
              total: totalDuration,
              progressBarColor: AppColors.primary,
              baseBarColor: AppColors.textColor.withOpacity(0.5),
              thumbColor: AppColors.primary,
              onSeek: (duration) {
                PlayerService.seek(duration);
              },
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}
