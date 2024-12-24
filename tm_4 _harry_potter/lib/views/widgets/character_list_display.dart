import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/favorites_cubit.dart';
import 'package:weather_app_1/data/models/character_model.dart';
import 'package:weather_app_1/views/pages/Character_detail.dart';

class CharacterListDiplay extends StatefulWidget {
  const CharacterListDiplay({
    super.key,
    required this.characterData,
  });

  final List<CharacterModel> characterData;

  @override
  State<CharacterListDiplay> createState() => _CharacterListDiplayState();
}

class _CharacterListDiplayState extends State<CharacterListDiplay> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favoritesState) {
        final filteredData = favoritesState.showingFavoritesOnly 
          ? widget.characterData.where((char) => favoritesState.favorites.contains(char.id)).toList()
          : widget.characterData;

        if (filteredData.isEmpty && favoritesState.showingFavoritesOnly) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.favorite_border, size: 64),
                SizedBox(height: 16),
                Text(
                  'No favorites yet',
                  style: TextStyle(fontSize: 18),
                ),
                Text(
                  'Add characters to your favorites',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          controller: _scrollController,  
          key: const PageStorageKey<String>('character_list'),
          itemCount: filteredData.length,
          itemBuilder: (BuildContext c, int index) {
            final character = filteredData[index];
            Color backgroundColor = index % 2 == 0 
              ? Theme.of(context).colorScheme.secondary 
              : Theme.of(context).colorScheme.primary;
            
            return Container(
              color: backgroundColor,
              child: ListTile(
                leading: CircleAvatar(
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