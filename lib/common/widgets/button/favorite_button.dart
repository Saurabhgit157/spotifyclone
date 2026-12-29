import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/theme/app_colors.dart';
import '../../../domain/entities/song/song.dart';
import '../../bloc/favorite_button_cubit.dart';
import '../../bloc/favorite_button_state.dart';

class FavoriteButton extends StatelessWidget {
  final SongEntity songEntity;
  final Function? function;

  const FavoriteButton({
    required this.songEntity,
    this.function,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FavoriteButtonCubit(),
      child: BlocBuilder<FavoriteButtonCubit, FavoriteButtonState>(
        builder: (context, state) {
          if (state is FavoriteButtonInitial) {
            return IconButton(
              onPressed: () async {
                await context.read<FavoriteButtonCubit>().favoriteButtonUpdated(songEntity.songId);
                if (function != null) {
                  function!();
                }
              },
              icon: Icon(
                songEntity.isFavorite ? Icons.favorite : Icons.favorite_outline_rounded,
                size: 25,
                color: songEntity.isFavorite ? AppColors.primary : AppColors.grey,
              ),
            );
          }

          if (state is FavoriteButtonUpdated) {
            return IconButton(
              onPressed: () async {
                await context.read<FavoriteButtonCubit>().favoriteButtonUpdated(songEntity.songId);
                if (function != null) {
                  function!();
                }
              },
              icon: Icon(
                state.isFavorite ? Icons.favorite : Icons.favorite_outline_rounded,
                size: 25,
                color: state.isFavorite ? AppColors.primary : AppColors.grey,
              ),
            );
          }

          return Container();
        },
      ),
    );
  }
}
