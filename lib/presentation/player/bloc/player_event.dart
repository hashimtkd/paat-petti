abstract class PlayerEvent {}

class PlaySongEvent extends PlayerEvent {
  final String songUrl;
  final String title;
  final String? albumImage;
  final Duration? position;
  final Duration? totalDuration;
  final String? artist;
  final String? heading;

  PlaySongEvent({
    required this.songUrl,
    required this.title,
    this.albumImage,
    this.position,
    this.totalDuration,
    this.artist,
    this.heading,
  });
}

class PauseSongEvent extends PlayerEvent {
  final String songUrl;
  PauseSongEvent({required this.songUrl});
}

class StopSongEvent extends PlayerEvent {
  final String songUrl;
  StopSongEvent(this.songUrl);
}

class UpdateProgressEvent extends PlayerEvent {
  final Duration position;
  final Duration totalDuration;
  UpdateProgressEvent({required this.position, required this.totalDuration});
}
