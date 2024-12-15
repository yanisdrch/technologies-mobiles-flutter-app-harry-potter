import 'package:bloc/bloc.dart';
import 'package:weather_app_1/data/models/character_model.dart';
import 'package:weather_app_1/data/services/character_api_provider.dart';

part 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterApiProvider characterApiProvider = CharacterApiProvider();

  CharacterCubit() : super(CharacterInitial());

  fetchData() async {
    emit(CharacterLoading());

    await Future.delayed(const Duration(seconds: 1));

    try {
      List<CharacterModel> data =
      await characterApiProvider.fetchCharacterList();
      emit(CharacterLoaded(data));
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }

  reset() {
    emit(CharacterInitial());
  }
}
