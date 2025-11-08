import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../blocs/player_bloc.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: BlocBuilder<PlayerBloc, PlayerState>(
          builder: (context, state) {
            if (state is PlayerPlaying || state is PlayerPaused) {
              final song = state.song!;
              final isPlaying = state is PlayerPlaying;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Close button
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_downward, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Album artwork placeholder
                  Container(
                    height: 300,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: song.artworkPath != null
                        ? Image.file(
                      File(song.artworkPath!),
                      fit: BoxFit.cover,
                    )
                        : const Icon(Icons.music_note, size: 100, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    song.title,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    song.artist,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 30),
                  // Playback controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.skip_previous, color: Colors.white, size: 36),
                        onPressed: () {
                          // TODO: add prev song logic
                        },
                      ),
                      IconButton(
                        icon: Icon(isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled, color: Colors.white, size: 64),
                        onPressed: () {
                          if (isPlaying) {
                            context.read<PlayerBloc>().add(PauseSongEvent());
                          } else {
                            context.read<PlayerBloc>().add(ResumeSongEvent());
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.skip_next, color: Colors.white, size: 36),
                        onPressed: () {
                          // TODO: add next song logic
                        },
                      ),
                    ],
                  ),
                  // TODO: Add progress bar
                ],
              );
            }
            return const Center(child: Text('No song playing', style: TextStyle(color: Colors.white)));
          },
        ),
      ),
    );
  }
}
