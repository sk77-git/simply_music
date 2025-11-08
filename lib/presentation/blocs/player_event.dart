part of 'player_bloc.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object?> get props => [];
}

class PlaySongEvent extends PlayerEvent {
  final Song song;
  const PlaySongEvent(this.song);

  @override
  List<Object?> get props => [song];
}

class PauseSongEvent extends PlayerEvent {}
class ResumeSongEvent extends PlayerEvent {}
class SeekSongEvent extends PlayerEvent {
  final Duration position;
  const SeekSongEvent(this.position);

  @override
  List<Object?> get props => [position];
}

class UpdatePositionEvent extends PlayerEvent {
  final Duration position;
  const UpdatePositionEvent(this.position);

  @override
  List<Object?> get props => [position];
}
