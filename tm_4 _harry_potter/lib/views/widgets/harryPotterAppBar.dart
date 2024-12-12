import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';

class HarryPotterAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HarryPotterAppBar({
    super.key, 
    required this.content,
    this.onClose,
    this.showCloseButton = false,
    this.actions = const [],
  });

  final String content;
  final VoidCallback? onClose;
  final bool showCloseButton;
  final List<Widget> actions; 

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(content),
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Theme.of(context).colorScheme.onPrimary,
      leading: showCloseButton
          ? IconButton(
              onPressed: onClose ?? () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            )
          : null,
      actions: [
        BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            return IconButton(
              onPressed: () {
                context.read<FavoritesCubit>().toggleShowFavorites();
              },
              icon: Icon(
                state.showingFavoritesOnly ? Icons.star : Icons.star_border,
              ),
            );
          },
        ),
        BlocBuilder<ConfigCubit, ConfigState>(
          builder: (context, state) {
            return IconButton(
              onPressed: () {
                context.read<ConfigCubit>().toggleDarkMode();
              },
              icon: Icon(
                state.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}