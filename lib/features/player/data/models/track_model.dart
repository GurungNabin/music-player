import 'package:music_player/features/player/domain/entities/track.dart';

class TrackModel extends Track {
  const TrackModel({
    required super.id,
    required super.title,
    required super.artist,
    required super.album,
    required super.artworkUrl,
    required super.duration,
    required super.sourceUrl,
    super.lyrics,
    super.genre,
    super.releaseDate,
    super.playCount,
    super.rating,
    super.isFavorite,
    super.addedDate,
    super.externalId,
    super.externalSource,
    super.externalUrl,
    super.filePath,
    super.fileType,
    super.fileSize,
  });

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    return TrackModel(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      album: json['album'] as String,
      artworkUrl: json['artworkUrl'] as String,
      duration: Duration(milliseconds: (json['duration'] ?? 0) as int),
      sourceUrl: json['sourceUrl'] as String,
      lyrics: json['lyrics'] as String?,
      genre: json['genre'] as String?,
      releaseDate:
          json['releaseDate'] != null
              ? DateTime.parse(json['releaseDate'] as String)
              : null,
      playCount: json['playCount'] as int?,
      rating: json['rating'] as int?,
      isFavorite: json['isFavorite'] as bool? ?? false,
      addedDate:
          json['addedDate'] != null
              ? DateTime.parse(json['addedDate'] as String)
              : null,
      externalId: json['externalId'] as String?,
      externalSource: json['externalSource'] as String?,
      externalUrl: json['externalUrl'] as String?,
      filePath: json['filePath'] as String?,
      fileType: json['fileType'] as String?,
      fileSize: json['fileSize'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'artworkUrl': artworkUrl,
      'duration': duration.inMilliseconds,
      'sourceUrl': sourceUrl,
      'lyrics': lyrics,
      'genre': genre,
      'releaseDate': releaseDate?.toIso8601String(),
      'playCount': playCount,
      'rating': rating,
      'isFavorite': isFavorite,
      'addedDate': addedDate?.toIso8601String(),
      'externalId': externalId,
      'externalSource': externalSource,
      'externalUrl': externalUrl,
      'filePath': filePath,
      'fileType': fileType,
      'fileSize': fileSize,
    };
  }
}
