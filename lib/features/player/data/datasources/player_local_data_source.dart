import 'package:music_player/features/player/data/models/track_model.dart';

abstract class PlayerLocalDataSource {
  Future<List<TrackModel>> getAllLocalTracks();
}
