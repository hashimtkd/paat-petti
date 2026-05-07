abstract class PlayerState {}

class PlayerInitialState extends PlayerState {}

class PlayerLoadingState extends PlayerState {}

class PlayerPlayingState extends PlayerState {
  final String songUrl;
  final String title;
  final String? albumImage;
  final Duration? position;
  final Duration? totalDuration;
  final String? artist;
  final String? heading;

  PlayerPlayingState({
    required this.songUrl,
    required this.title,
    required this.albumImage,
    this.position,
    this.totalDuration,
    this.artist,
    this.heading,
  });
}

class PlayerPausedState extends PlayerState {
  final String songUrl;
  final String? title;
  final String? albumImage;
  PlayerPausedState(this.songUrl, this.title, this.albumImage);
}

class PlayerStoppedState extends PlayerState {
  final String songUrl;
  final String? title;
  final String? albumImage;

  PlayerStoppedState({required this.songUrl, this.title, this.albumImage});
}

class SeekState extends PlayerState {
  final Duration position;
  SeekState({required this.position});
}
