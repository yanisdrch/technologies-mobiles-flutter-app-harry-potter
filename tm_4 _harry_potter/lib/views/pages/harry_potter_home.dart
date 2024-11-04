import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';
import 'package:weather_app_1/main.dart';
import 'package:weather_app_1/models/weather_data.dart';
import 'package:weather_app_1/services/weather_service.dart';
import 'package:weather_app_1/views/widgets/coordinate_form_field.dart';
import 'package:weather_app_1/views/widgets/harryPotterAppBar.dart';
import 'package:weather_app_1/views/widgets/character_list_display.dart';
import 'package:weather_app_1/views/widgets/weather_display.dart';

class HarryPotterHome extends StatefulWidget {
  const HarryPotterHome({super.key});

  @override
  State<HarryPotterHome> createState() => _HarryPotterHomeState();
}

class _HarryPotterHomeState extends State<HarryPotterHome> {
  @override
  Widget build(BuildContext context) {
    CharacterCubit cubit = context.read<CharacterCubit>();

    return Scaffold(
      appBar: HarryPotterAppBar(content: "Harry Potter"),   
     body: Center(
        child: BlocBuilder<CharacterCubit, CharacterState>(
          builder: (context, state) {
            if (state is CharacterInitial) {
              return buildInitial(context, cubit);
            } else if (state is CharacterLoading) {
              return const CircularProgressIndicator();
            } else if (state is CharacterLoaded) {
              return CharacterListDiplay(characterData: state.characterData);
            } else if (state is CharacterError) {
              return Text(state.message);
            }
            return Text("$state");
          },
        ),
      ),
    );
  }

  Widget buildInitial(BuildContext context, CharacterCubit cubit){
    return Column(
      children: [
        Text("Welcome to Hogwarts"),
        TextButton(onPressed: () => cubit.fetchData(), child: Text("Click here to see the population of Hogwarts"))
      ],
    );
  }
}
