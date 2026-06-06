part of 'product_view.dart';

class ProductCubit extends Cubit<ProductState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  ApiRepository apiRepository = ApiRepository();
  final int limit = 15;

  ProductCubit(super.initialState) {
    _init();
  }

  Future<void> _init() async {
    final favorites = await _databaseHelper.getFavorites();
    emit(state.copyWith(favoriteIds: favorites));
    await getProduct();
  }

  Future<void> getProduct() async {
    final page = (state.productList.length ~/ limit) + 1;
    emit(state.copyWith(isLoading: true));

    try {
      final result = await apiRepository.loadProduct(skip: page, limit: limit);

      emit(state.copyWith(
        productList: List.from(state.productList)..addAll(result), 
        isLoading: false, 
        reachAtEnd: result.length < limit
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> onRefresh() async {
    emit(state.copyWith(productList: [], reachAtEnd: false, isLoading: false));
    // Also re-fetch favorites just in case
    final favorites = await _databaseHelper.getFavorites();
    emit(state.copyWith(favoriteIds: favorites));
    getProduct();
  }

  Future<void> onScrollEnd() async {
    if (state.isLoading || state.reachAtEnd) return;
    getProduct();
  }

  Future<void> syncFavorites() async {
    final favorites = await _databaseHelper.getFavorites();
    emit(state.copyWith(favoriteIds: favorites));
  }

  Future<void> toggleFavorite(ProductElement product) async {
    if (product.id == null) return;
    final isNowFavorite = await _databaseHelper.toggleFavorite(product);
    
    final updatedFavorites = Set<int>.from(state.favoriteIds);
    if (isNowFavorite) {
      updatedFavorites.add(product.id!);
    } else {
      updatedFavorites.remove(product.id!);
    }
    
    emit(state.copyWith(favoriteIds: updatedFavorites));
  }
}
