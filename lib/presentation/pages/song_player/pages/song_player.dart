import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/widgets/appbar/app_bar.dart';
import '../../../../common/widgets/button/favorite_button.dart';
import '../../../../core/config/theme/app_colors.dart';
import '../../../../domain/entities/song/song.dart';
import '../bloc/song_player_cubit.dart';
import '../bloc/song_player_state.dart';

class SongPlayerPage extends StatelessWidget {
  final SongEntity songEntity;

  const SongPlayerPage({
    required this.songEntity,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title: const Text(
          'Now Playing',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        action: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_vert_rounded),
        ),
      ),
      body: BlocProvider(
        create: (_) => SongPlayerCubit()..loadSong(
          (songEntity.songUrl != null && songEntity.songUrl!.isNotEmpty)
              ? songEntity.songUrl!
              : 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            children: [
              _songCover(context),
              const SizedBox(height: 20),
              _songDetail(),
              const SizedBox(height: 30),
              _songPlayer(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _songCover(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.darkGrey,
      ),
      child: const Center(
        child: Icon(
          Icons.music_note_rounded,
          size: 100,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _songDetail() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              songEntity.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              songEntity.artist,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: AppColors.grey,
              ),
            ),
          ],
        ),
        FavoriteButton(
          songEntity: songEntity,
        ),
      ],
    );
  }

  Widget _songPlayer(BuildContext context) {
    return BlocBuilder<SongPlayerCubit, SongPlayerState>(
      builder: (context, state) {
        if (state is SongPlayerLoading) {
          return const CircularProgressIndicator(
            color: AppColors.primary,
          );
        }
        if (state is SongPlayerLoaded) {
          var cubit = context.read<SongPlayerCubit>();
          return Column(
            children: [
              Slider(
                value: cubit.songPosition.inSeconds.toDouble().clamp(
                      0.0,
                      cubit.songDuration.inSeconds.toDouble() > 0
                          ? cubit.songDuration.inSeconds.toDouble()
                          : 1.0,
                    ),
                min: 0.0,
                max: cubit.songDuration.inSeconds.toDouble() > 0
                    ? cubit.songDuration.inSeconds.toDouble()
                    : 1.0,
                activeColor: AppColors.primary,
                inactiveColor: AppColors.grey.withOpacity(0.3),
                onChanged: (val) {
                  cubit.seekSong(Duration(seconds: val.toInt()));
                },
              ),

              const SizedBox(height: 5),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(cubit.songPosition),
                    style: const TextStyle(
                      color: AppColors.grey,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    _formatDuration(cubit.songDuration),
                    style: const TextStyle(
                      color: AppColors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              GestureDetector(
                onTap: () {
                  cubit.playOrPauseSong();
                },
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  child: Icon(
                    cubit.audioPlayer.playing
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 35,
                  ),
                ),
              ),
            ],
          );
        }
        return const Text(
          'Failed to load audio',
          style: TextStyle(color: AppColors.grey),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
