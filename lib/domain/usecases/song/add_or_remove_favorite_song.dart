import 'package:dartz/dartz.dart';
import '../../repository/song/song_repository.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../service_locator.dart';

class AddOrRemoveFavoriteSongUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return await sl<SongsRepository>().addOrRemoveFavoriteSong(params!);
  }
}
