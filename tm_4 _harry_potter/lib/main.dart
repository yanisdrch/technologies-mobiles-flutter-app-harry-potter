import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';
import 'package:weather_app_1/views/pages/harry_potter_home.dart';

void main() async {
  runApp(const HarryPotterApp());
}

class HarryPotterApp extends StatelessWidget {
  const HarryPotterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ConfigCubit>(
          create: (context) => ConfigCubit(),
        ),
        BlocProvider<CharacterCubit>(
          create: (context) => CharacterCubit(),
        ),
        BlocProvider<FavoritesCubit>(
          create: (context) => FavoritesCubit(),
        ),
      ],
      child: BlocBuilder<ConfigCubit, ConfigState>(
        builder: (context, state) {
          final ThemeData lightTheme = ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ).copyWith(
            primary: const Color.fromARGB(219, 200, 125, 235),
            secondary: const Color.fromARGB(255, 200, 125, 235),
            surface: Colors.white,
            ),

          );

          final ThemeData darkTheme = ThemeData(
            colorScheme: ColorScheme.fromSeed(
              brightness: Brightness.dark,
              seedColor: Colors.deepPurple,
              primary: Colors.deepPurple,
              secondary: Colors.deepPurple.shade400,
              surface: const Color.fromARGB(255, 0, 0, 0),
            ),
          );

          return MaterialApp(
            home: const HarryPotterHome(),
            debugShowCheckedModeBanner: false,
            title: 'Harry Potter',
            theme: state.isDarkMode ? darkTheme : lightTheme,
          );
        }
      ),
    );
  }
}
