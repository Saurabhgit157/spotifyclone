import '../../repository/song/song_repository.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../service_locator.dart';

class IsFavoriteSongUseCase implements UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) async {
    return await sl<SongsRepository>().isFavoriteSong(params!);
  }
}
