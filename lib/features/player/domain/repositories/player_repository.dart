import 'package:dartz/dartz.dart';
import 'package:music_player/core/error/failures.dart';
import 'package:music_player/features/player/domain/entities/track.dart';

abstract class PlayerRepository {
  Future<Either<Failure, List<Track>>> getAllTracks();
}