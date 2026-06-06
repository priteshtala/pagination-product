part of 'favorite_view.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();

  FavoriteCubit() : super(const FavoriteState()) {
    getFavorites();
  }

  Future<void> getFavorites() async {
    emit(state.copyWith(isLoading: true));
    try {
      final favorites = await _databaseHelper.getAllFavoriteProducts();
      emit(state.copyWith(favoriteProducts: favorites, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> removeFavorite(ProductElement product) async {
    if (product.id == null) return;
    
    await _databaseHelper.removeFavorite(product.id!);

    // Remove from state instantly
    final updatedList = List<ProductElement>.from(state.favoriteProducts)
      ..removeWhere((p) => p.id == product.id);
      
    emit(state.copyWith(favoriteProducts: updatedList));
  }
}
