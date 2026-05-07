import 'package:just_audio/just_audio.dart';

class PlayerService {
  static final AudioPlayer player = AudioPlayer();

  static String? currentTitle;
  static String? currentSongUrl;
  static String? currentAlbumImage;
  static String? currentArtist;
  static String? currentHeading;

  static Future<void> play(
    String url,
    String title,
    String? albumImage,
    String? artist,
    String? heading,
    
  ) async {
    try {
      currentTitle = title;
      currentSongUrl = url;
      currentAlbumImage = albumImage;
      currentArtist = artist;
      currentHeading = heading;

      await player.setUrl(url);
      player.play();
    } catch (e) {
      print("Error: $e");
    }
  }

  static void pause() {
    player.pause();
  }

  static void stop() {
    player.stop();
  }

  static void next() {
    player.nextIndex;
  }

  static void previous() {
    player.previousIndex;
  }

  static void seek(Duration position) {
    player.seek(position);
  }
}
