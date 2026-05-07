class SongModel {
  final String title;
  final String artist;
  final String audio;
  final String image;

  SongModel({
    required this.title,
    required this.artist,
    required this.audio,
    required this.image,
  });

  factory SongModel.fromJson(Map<String, dynamic> json) {
    return SongModel(
      title: json['name'] ?? '',
      artist: json['artist_name'] ?? '',
      audio: json['audio'] ?? '',
      image: json['album_image'] ?? '',
    );
  }
}
