import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';
import 'package:weather_app_1/cubit/weather_day_cubit.dart';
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
        BlocProvider<WeatherDayCubit>(
          create: (context) => WeatherDayCubit(),
        ),
      ],
      child: BlocBuilder<ConfigCubit, ConfigState>(
        builder: (context, state) {
          return MaterialApp(
            home: const HarryPotterHome(),
            debugShowCheckedModeBanner: false,
            title: 'Weather App',
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: state.isDarkMode
                  ? const ColorScheme.dark()
                  : ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
          );
        },
      ),
    );
  }
}
