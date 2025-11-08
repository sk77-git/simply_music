import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simply_music/presentation/blocs/player_bloc.dart';
import 'package:simply_music/presentation/features/player/pages/player_page.dart';


class BottomPlayer extends StatelessWidget {
  const BottomPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerBloc, PlayerState>(
      builder: (context, state) {
        final song = state.song;
        if (song == null) return const SizedBox.shrink();

        final isPlaying = state is PlayerPlaying;

        return Container(
          height: 80,
          color: Colors.grey[900],
          child: Row(
            children: [
              Expanded(
                child: ListTile(
                  title: Text(song.title, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(song.artist, style: const TextStyle(color: Colors.white70)),
                ),
              ),
              IconButton(
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white),
                onPressed: () {
                  if (isPlaying) {
                    context.read<PlayerBloc>().add(PauseSongEvent());
                  } else {
                    context.read<PlayerBloc>().add(ResumeSongEvent());
                  }
                },
              ),
              IconButton(
                icon: const Icon(Icons.expand_less, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<PlayerBloc>(),
                        child: const PlayerPage(),
                      ),
                    ),
                  );
                },
              ),

            ],
          ),
        );
      },
    );
  }
}
