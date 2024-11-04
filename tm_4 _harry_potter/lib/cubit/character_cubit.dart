import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather_app_1/models/character_model.dart';
import 'package:weather_app_1/models/weather_data.dart';
import 'package:weather_app_1/services/character_api_provider.dart';
import 'package:weather_app_1/services/weather_service.dart';

part 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final WeatherService weatherService = WeatherService();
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
