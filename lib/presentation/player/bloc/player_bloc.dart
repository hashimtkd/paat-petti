import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/services/player_service.dart';
import 'package:paat_petti/presentation/player/bloc/player_event.dart';
import 'package:paat_petti/presentation/player/bloc/player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  PlayerBloc() : super(PlayerInitialState()) {
    PlayerService.player.positionStream.listen((position) {
      final totalDuration = PlayerService.player.duration;
      add(
        UpdateProgressEvent(
          position: position,
          totalDuration: totalDuration ?? Duration.zero,
        ),
      );
    });

    on<PlaySongEvent>((event, emit) async {
      emit(PlayerLoadingState());
      try {
        await PlayerService.play(
          event.songUrl,
          event.title,
          event.albumImage,
          event.artist,
          event.heading,
        );
        emit(
          PlayerPlayingState(
            songUrl: event.songUrl,
            title: event.title,
            albumImage: event.albumImage,
            artist: event.artist,
            heading: event.heading,
          ),
        );
      } catch (e) {
        emit(PlayerInitialState());
      }
    });

    on<PauseSongEvent>((event, emit) async {
      PlayerService.pause();
      emit(
        PlayerPausedState(
          event.songUrl,
          PlayerService.currentTitle,
          PlayerService.currentAlbumImage,
        ),
      );
    });

    on<StopSongEvent>((event, emit) {
      PlayerService.stop();
      emit(PlayerStoppedState(songUrl: event.songUrl));
    });

    on<UpdateProgressEvent>((event, emit) {
      final currentState = state;

      if (currentState is PlayerPlayingState) {
        emit(
          PlayerPlayingState(
            songUrl: currentState.songUrl,
            title: currentState.title,
            albumImage: currentState.albumImage,
            position: event.position,
            totalDuration: event.totalDuration,
          ),
        );
      }
    });
  }
}
