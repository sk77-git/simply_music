import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/entities/song.dart';
import '../../../../domain/usecases/get_local_songs.dart';

part 'list_event.dart';
part 'list_state.dart';

class ListBloc extends Bloc<ListEvent, ListState> {
  final GetLocalSongsUseCase getLocalSongs;

  ListBloc({required this.getLocalSongs}) : super(ListLoading()) {
    on<LoadSongs>(_onLoadSongs);
  }

  Future<void> _onLoadSongs(LoadSongs event, Emitter<ListState> emit) async {
    emit(ListLoading());
    try {
      final songs = await getLocalSongs();
      emit(ListLoaded(songs: songs));
    } catch (_) {
      emit(ListError(message: 'Failed to load songs'));
    }
  }
}
