import 'package:on_audio_query/on_audio_query.dart' hide SongModel;
import '../models/song_model.dart';

class LocalMusicDataSource {
  final OnAudioQuery audioQuery = OnAudioQuery();

  Future<List<SongModel>> fetchLocalSongs() async {
    // Request permission first
    final permissionGranted = await audioQuery.permissionsRequest();
    if (!permissionGranted) return [];

    final songs = await audioQuery.querySongs(
      sortType: SongSortType.TITLE,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
    );

    return songs.map((s) => SongModel(
      id: s.id.toString(),
      title: s.title,
      artist: s.artist ?? 'Unknown',
      album: s.album ?? 'Unknown',
      duration: Duration(milliseconds: s.duration ?? 0),
      filePath: s.data,
      artworkPath:null,
    )).toList();
  }
}
