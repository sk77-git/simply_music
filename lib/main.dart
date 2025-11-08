import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simply_music/data/repositories/music_repository_impl.dart';
import 'core/theme/app_theme.dart';
import 'data/sources/local_music_data_source.dart';
import 'domain/usecases/get_local_songs.dart';
import 'presentation/features/list/blocs/list_bloc.dart';
import 'presentation/blocs/player_bloc.dart';
import 'presentation/features/list/pages/list_page.dart';
import 'presentation/features/splash/pages/splash_page.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        // PlayerBloc is global
        BlocProvider<PlayerBloc>(
          create: (_) => PlayerBloc(),
        ),
        // ListBloc can access GetLocalSongsUseCase here
        BlocProvider<ListBloc>(
          create: (_) => ListBloc(
            getLocalSongs: GetLocalSongsUseCase(MusicRepositoryImpl(LocalMusicDataSource())),
          )..add(LoadSongs()),
        ),
      ],
      child: const SimplyMusicApp(),
    ),
  );
}

class SimplyMusicApp extends StatelessWidget {
  const SimplyMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimplyMusic',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
    );
  }
}
