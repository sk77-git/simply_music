import '../entities/song.dart';
import '../repositories/music_repository.dart';

class GetLocalSongsUseCase {
  final MusicRepository repository;

  GetLocalSongsUseCase(this.repository);

  Future<List<Song>> call() async {
    return repository.getLocalSongs();
  }
}
