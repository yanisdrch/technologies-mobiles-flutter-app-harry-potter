import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';

class HarryPotterAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HarryPotterAppBar({required this.content,     this.onClose,     this.showCloseButton = false,});

  final String content; 
  final VoidCallback? onClose;
  final bool showCloseButton;


  @override
  Widget build(BuildContext context) {
  ConfigCubit configCubit = context.read<ConfigCubit>();
  CharacterCubit cubit = context.read<CharacterCubit>();
      Widget? action;
    action = IconButton(
      onPressed: () {
        cubit.reset();
      },
      icon: const Icon(Icons.arrow_back),
    );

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