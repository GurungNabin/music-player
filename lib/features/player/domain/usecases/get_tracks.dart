import 'package:dartz/dartz.dart';
import 'package:music_player/core/error/failures.dart';
import 'package:music_player/core/usecases/usecase.dart';
import 'package:music_player/features/player/domain/entities/track.dart';
import 'package:music_player/features/player/domain/repositories/player_repository.dart';

class GetTracks implements UseCase<List<Track>, NoParams>{
  final PlayerRepository repository;

  GetTracks(this.repository);

  @override
  Future<Either<Failure, List<Track>>> call(NoParams params) {
    return repository.getAllTracks();
  }
}

class NoParams {
}