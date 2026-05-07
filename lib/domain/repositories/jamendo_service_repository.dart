import 'package:paat_petti/data/models/song_model.dart';

abstract class JamendoServiceRepository {
  Future<List<SongModel>> fetchSong();
}
