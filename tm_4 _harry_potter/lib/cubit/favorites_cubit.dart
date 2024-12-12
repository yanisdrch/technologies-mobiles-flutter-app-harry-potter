import 'package:bloc/bloc.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesState(favorites: [], showingFavoritesOnly: false));

  void toggleFavorite(String characterId) {
    final currentFavorites = List<String>.from(state.favorites);
    if (currentFavorites.contains(characterId)) {
      currentFavorites.remove(characterId);
    } else {
      currentFavorites.add(characterId);
    }
    emit(state.copyWith(favorites: currentFavorites));
  }

  void toggleShowFavorites() {
    emit(state.copyWith(showingFavoritesOnly: !state.showingFavoritesOnly));
  }
}

class FavoritesState {
  final List<String> favorites;
  final bool showingFavoritesOnly;

  FavoritesState({
    required this.favorites,
    required this.showingFavoritesOnly,
  });

  FavoritesState copyWith({
    List<String>? favorites,
    bool? showingFavoritesOnly,
  }) {
    return FavoritesState(
      favorites: favorites ?? this.favorites,
      showingFavoritesOnly: showingFavoritesOnly ?? this.showingFavoritesOnly,
    );
  }
}