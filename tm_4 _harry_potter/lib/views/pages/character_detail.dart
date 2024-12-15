import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';
import 'package:weather_app_1/data/models/character_model.dart';
import 'package:weather_app_1/views/widgets/harryPotterAppBar.dart';

class CharacterDetailPage extends StatelessWidget {
  final CharacterModel character;

  CharacterDetailPage({required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HarryPotterAppBar(
        content: character.name, 
        showCloseButton: true,
        actions: [
          IconButton(
            onPressed: () {
              context.read<FavoritesCubit>().toggleFavorite(character.id);
            },
            icon: BlocBuilder<FavoritesCubit, FavoritesState>(
              builder: (context, state) {
                final isFavorite = state.favorites.contains(character.id);
                return Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                );
              },
            ),
          ),
        ],
      ),
      body: Container(
        color: Theme.of(context).primaryColor,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (character.image.isNotEmpty)
                Center(
                  child: Container(
                    width: 200,
                    height: 300,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(character.image),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              SizedBox(height: 20),
              DetailItem(title: 'Name', value: character.name),
              DetailItem(title: 'House', value: character.house),
              DetailItem(title: 'Date of Birth', value: character.dateOfBirth),
              DetailItem(title: 'Actor', value: character.actor),
              DetailItem(title: 'Species', value: character.species),
              DetailItem(title: 'Gender', value: character.gender),
              DetailItem(title: 'Ancestry', value: character.ancestry),
              DetailItem(title: 'Eye Color', value: character.eyeColour),
              DetailItem(title: 'Hair Color', value: character.hairColour),
              DetailItem(title: 'Patronus', value: character.patronus),
              DetailItem(
                  title: 'Hogwarts Student',
                  value: character.hogwartsStudent ? 'Yes' : 'No'),
              DetailItem(
                  title: 'Hogwarts Staff',
                  value: character.hogwartsStaff ? 'Yes' : 'No'),
              DetailItem(title: 'Alive', value: character.alive ? 'Yes' : 'No'),
              if (character.image.isEmpty) SizedBox(height: 92),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailItem extends StatelessWidget {
  final String title;
  final String value;

  DetailItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$title:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value.isNotEmpty ? value : 'Unknown'),
          ),
        ],
      ),
    );
  }
}