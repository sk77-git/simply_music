import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/list_bloc.dart';
import '../../../blocs/player_bloc.dart';
import '../widgets/bottom_player.dart';
import '../widgets/song_tile.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SimplyMusic')),
      body: Stack(
        children: [
          BlocBuilder<ListBloc, ListState>(
            builder: (context, state) {
              if (state is ListLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ListLoaded) {
                final songs = state.songs;
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: songs.length,
                  itemBuilder: (context, index) {
                    final song = songs[index];
                    return SongTile(
                      title: song.title,
                      artist: song.artist,
                      onTap: () {
                        context.read<PlayerBloc>().add(PlaySongEvent(song));
                      },
                    );
                  },
                );
              } else {
                return const Center(child: Text('No songs found'));
              }
            },
          ),
          const Align(
            alignment: Alignment.bottomCenter,
            child: BottomPlayer(),
          ),
        ],
      ),
    );
  }
}
