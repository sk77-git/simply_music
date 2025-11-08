part of 'player_bloc.dart';

abstract class PlayerState extends Equatable {
  final Song? song;
  final Duration? position;

  const PlayerState({this.song, this.position});

  @override
  List<Object?> get props => [song ?? '', position ?? Duration.zero];
}

class PlayerInitial extends PlayerState {}

class PlayerPlaying extends PlayerState {
  const PlayerPlaying({required Song song, required Duration position})
      : super(song: song, position: position);
}

class PlayerPaused extends PlayerState {
  const PlayerPaused() : super();
}

class PlayerError extends PlayerState {
  final String message;
  const PlayerError({required this.message});

  @override
  List<Object?> get props => [message];
}
