part of 'favorite_view.dart';

class FavoriteState extends Equatable {
  final List<ProductElement> favoriteProducts;
  final bool isLoading;

  @override
  List<Object?> get props => [favoriteProducts, isLoading];

  const FavoriteState({this.favoriteProducts = const [], this.isLoading = true});

  FavoriteState copyWith({List<ProductElement>? favoriteProducts, bool? isLoading}) {
    return FavoriteState(favoriteProducts: favoriteProducts ?? this.favoriteProducts, isLoading: isLoading ?? this.isLoading);
  }
}
