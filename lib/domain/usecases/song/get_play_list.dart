import 'package:dartz/dartz.dart';
import '../../repository/song/song_repository.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../service_locator.dart';

class GetPlayListUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({params}) async {
    return await sl<SongsRepository>().getPlayList();
  }
}
