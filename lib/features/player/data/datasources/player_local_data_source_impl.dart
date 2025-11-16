import 'package:music_player/features/player/data/datasources/player_local_data_source.dart';
import 'package:music_player/features/player/data/models/track_model.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';

class PlayerLocalDataSourceImpl implements PlayerLocalDataSource {
  final OnAudioQuery _audioQuery = OnAudioQuery();

  @override
  Future<List<TrackModel>> getAllLocalTracks() async {
    final status = await Permission.audio.request();
    if (!status.isGranted) {
      throw Exception('Audio permission not granted');
    }

    final songs = await _audioQuery.querySongs();

    List<TrackModel> tracks = [];

    for (var song in songs) {
      tracks.add(
        TrackModel(
          id: song.id.toString(),
          title: song.title,
          artist: song.artist ?? 'Unknown Artist',
          album: song.album ?? 'Unknown Album',
          artworkUrl: '',
          sourceUrl: song.uri ?? '',
          filePath: song.data,
          fileType: null,
          fileSize: song.size.toString(),
          addedDate:
              song.dateAdded != null
                  ? DateTime.fromMillisecondsSinceEpoch(song.dateAdded!)
                  : null,
          isFavorite: false,
          duration:
              song.duration != null
                  ? Duration(milliseconds: song.duration!)
                  : Duration.zero,
        ),
      );
    }

    return tracks;
  }
}
