// player_bloc.dart
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:simply_music/domain/entities/song.dart';

part 'player_event.dart';
part 'player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  PlayerBloc() : super(PlayerInitial()) {
    on<PlaySongEvent>((event, emit) async {
      try {
        await _audioPlayer.setFilePath(event.song.filePath);
        _audioPlayer.play();
        emit(PlayerPlaying(song: event.song, position: Duration.zero));
      } catch (e) {
        emit(PlayerError(message: e.toString()));
      }
    });

    on<PauseSongEvent>((event, emit) async {
      await _audioPlayer.pause();
      emit(PlayerPaused());
    });

    on<ResumeSongEvent>((event, emit) async {
      await _audioPlayer.play();
      emit(PlayerPlaying(song: state.song!, position: _audioPlayer.position));
    });

    on<SeekSongEvent>((event, emit) async {
      await _audioPlayer.seek(event.position);
      if (state is PlayerPlaying) {
        emit(PlayerPlaying(song: state.song!, position: event.position));
      }
    });

    _audioPlayer.positionStream.listen((pos) {
      if (state is PlayerPlaying) {
        add(UpdatePositionEvent(pos));
      }
    });

    on<UpdatePositionEvent>((event, emit) {
      if (state is PlayerPlaying) {
        emit(PlayerPlaying(song: state.song!, position: event.position));
      }
    });
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}
