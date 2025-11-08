part of 'list_bloc.dart';

abstract class ListState {}

class ListLoading extends ListState {}

class ListLoaded extends ListState {
  final List<Song> songs;
  ListLoaded({required this.songs});
}

class ListError extends ListState {
  final String message;
  ListError({required this.message});
}
