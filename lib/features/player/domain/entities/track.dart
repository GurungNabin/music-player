import 'package:equatable/equatable.dart';

class Track extends Equatable {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String artworkUrl;
  final Duration duration;
  final String sourceUrl;
  final String? lyrics;
  final String? genre;
  final DateTime? releaseDate;
  final int? playCount;
  final int? rating;
  final bool isFavorite;
  final DateTime? addedDate;
  final String? externalId;
  final String? externalSource;
  final String? externalUrl;
  final String? filePath;
  final String? fileType;
  final String? fileSize;

  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artworkUrl,
    required this.duration,
    required this.sourceUrl,
    this.lyrics,
    this.genre,
    this.releaseDate,
    this.playCount,
    this.rating,
    this.isFavorite = false,
    this.addedDate,
    this.externalId,
    this.externalSource,
    this.externalUrl,
    this.filePath,
    this.fileType,
    this.fileSize,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    artist,
    album,
    artworkUrl,
    duration,
    sourceUrl,
    lyrics,
    genre,
    releaseDate,
    playCount,
    rating,
    isFavorite,
    addedDate,
    externalId,
    externalSource,
    externalUrl,
    filePath,
    fileType,
    fileSize,
  ];
}
