import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:paat_petti/core/constants/api_keys.dart';
import 'package:paat_petti/data/models/song_model.dart';

class JamendoService {
  final String clientId = ApiKeys.jamendoClientId;

  Future<List<SongModel>> fetchSongs() async {
    try {
      final url =
          "https://api.jamendo.com/v3.0/tracks/?client_id=$clientId&limit=20";

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        List songs = data['results'];

        return songs.map((e) => SongModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load songs");
      }
    } catch (e) {
      throw Exception("Error : $e");
    }
  }
}
