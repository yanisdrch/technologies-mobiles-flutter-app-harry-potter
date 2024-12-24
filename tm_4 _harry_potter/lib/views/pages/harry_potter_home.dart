import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/character_cubit.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';
import 'package:weather_app_1/views/widgets/harryPotterAppBar.dart';
import 'package:weather_app_1/views/widgets/character_list_display.dart';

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
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 48, 16, 8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Text(
                'Harry Potter',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('All Characters'),
              onTap: () {
                context.read<FavoritesCubit>().toggleShowFavorites(false);
                if (context.read<CharacterCubit>().state is CharacterInitial) {
                  cubit.fetchData();
                }
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favorites'),
              onTap: () {
                context.read<FavoritesCubit>().toggleShowFavorites(true);
                if (context.read<CharacterCubit>().state is CharacterInitial) {
                  cubit.fetchData();
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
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
