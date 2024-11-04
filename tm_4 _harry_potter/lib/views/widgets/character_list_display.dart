import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app_1/cubit/config_cubit.dart';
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

    return  BlocBuilder<ConfigCubit, ConfigState>(
        builder: (context, state) {
          return ListView.builder(
      key: ValueKey(state.isDarkMode),
      itemCount: characterData.length,
      itemBuilder: (BuildContext context, int index) {
        Color backgroundColor = index %2 == 0 ?Theme.of(context).colorScheme.secondary : Theme.of(context).primaryColor;
        return Container(
          color: backgroundColor,
          child: ListTile(
            leading: CircleAvatar( //Todo foreground
              backgroundImage: characterData[index].image.isEmpty
               ? AssetImage('assets/images/placeholder.png') as ImageProvider<Object>
               : NetworkImage(characterData[index].image),
            ),
            title: Text(characterData[index].name, style: Theme.of(context).textTheme.bodyLarge,),
            subtitle: Text(characterData[index].house, style: Theme.of(context).textTheme.bodyMedium),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CharacterDetailPage(character: characterData[index]),
                ),
              );
            },          ),
        );
      },
    );  
  }
    );
  }

    
}