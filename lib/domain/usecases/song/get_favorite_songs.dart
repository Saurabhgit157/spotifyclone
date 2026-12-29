import 'package:dartz/dartz.dart';
import 'package:spotifyclone/domain/repository/song/song_repository.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../service_locator.dart';

class GetFavoriteSongsUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SongsRepository>().getFavoriteSongs();
  }
}
