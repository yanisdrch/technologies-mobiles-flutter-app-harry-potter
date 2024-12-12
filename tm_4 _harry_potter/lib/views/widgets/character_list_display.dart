import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';
import 'package:weather_app_1/models/character_model.dart';
import 'package:weather_app_1/views/pages/Character_detail.dart';

class CharacterListDiplay extends StatelessWidget{

  const CharacterListDiplay({
    super.key,
    required this.characterData,
  });

  final List<CharacterModel> characterData;

  @override
  Widget build(BuildContext context) {

    characterData[1].image;

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favoritesState) {
        final filteredData = favoritesState.showingFavoritesOnly 
          ? characterData.where((char) => favoritesState.favorites.contains(char.id)).toList()
          : characterData;

        return ListView.builder(
          key: UniqueKey(),
          itemCount: filteredData.length,
          itemBuilder: (BuildContext c, int index) {
            final character = filteredData[index];
            Color backgroundColor = index % 2 == 0 
              ? Theme.of(context).colorScheme.secondary 
              : Theme.of(context).colorScheme.primary;
            
            return Container(
              color: backgroundColor,
              child: ListTile(
                leading: CircleAvatar( //Todo foreground
                  backgroundImage: character.image.isEmpty
                   ? AssetImage('assets/images/placeholder.png') as ImageProvider<Object>
                   : NetworkImage(character.image),
                ),
                title: Text(character.name, style: Theme.of(context).textTheme.bodyLarge,),
                subtitle: Text(character.house, style: Theme.of(context).textTheme.bodyMedium),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CharacterDetailPage(character: character),
                    ),
                  );
                },
                trailing: IconButton(
                  icon: Icon(
                    favoritesState.favorites.contains(character.id) 
                      ? Icons.favorite 
                      : Icons.favorite_border,
                    color: favoritesState.favorites.contains(character.id) ? Colors.red : null,
                  ),
                  onPressed: () {
                    context.read<FavoritesCubit>().toggleFavorite(character.id);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}