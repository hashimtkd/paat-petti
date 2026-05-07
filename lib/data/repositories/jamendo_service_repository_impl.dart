import 'package:paat_petti/data/datasource/remote/jamendo_service.dart';
import 'package:paat_petti/data/models/song_model.dart';
import 'package:paat_petti/domain/repositories/jamendo_service_repository.dart';

class JamendoServiceRepositoryImpl implements JamendoServiceRepository {
  final JamendoService songService;

  JamendoServiceRepositoryImpl({required this.songService});

  @override
  Future<List<SongModel>> fetchSong() async {
    return songService.fetchSongs();
  }
}
