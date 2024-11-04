import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';

class HarryPotterAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HarryPotterAppBar({required this.content});

  final String content; 


  @override
  Widget build(BuildContext context) {
  ConfigCubit configCubit = context.read<ConfigCubit>();
  CharacterCubit cubit = context.read<CharacterCubit>();
      Widget? action;
    action = IconButton(
      onPressed: () {
        cubit.reset();
      },
      icon: const Icon(Icons.clear),
    );

  return AppBar(
        title: Text(content),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        leading: action,
        actions: [
          IconButton(
            onPressed: () {
              configCubit.toggleDarkMode();
            },
            icon: configCubit.state.isDarkMode
                ? const Icon(Icons.light_mode)
                : const Icon(Icons.dark_mode),
          )
        ],
      );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}