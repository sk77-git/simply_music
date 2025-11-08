import '../../domain/entities/song.dart';
import '../../domain/repositories/music_repository.dart';
import '../models/song_model.dart';
import '../sources/local_music_data_source.dart';

class MusicRepositoryImpl implements MusicRepository {
  final LocalMusicDataSource dataSource;

  MusicRepositoryImpl(this.dataSource);

  @override
  Future<List<Song>> getLocalSongs() async {
    final songModels = await dataSource.fetchLocalSongs();
    return songModels;
  }
}
