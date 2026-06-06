part of 'product_view.dart';

final class ProductState extends Equatable {
  final List<ProductElement> productList;
  final bool isLoading;
  final bool reachAtEnd;
  final Set<int> favoriteIds;

  @override
  List<Object?> get props => [productList, isLoading, reachAtEnd, favoriteIds];

  const ProductState({
    this.productList = const [], 
    this.isLoading = true, 
    this.reachAtEnd = false,
    this.favoriteIds = const {},
  });

  ProductState copyWith({
    List<ProductElement>? productList, 
    bool? isLoading, 
    bool? reachAtEnd,
    Set<int>? favoriteIds,
  }) {
    return ProductState(
      productList: productList ?? this.productList,
      isLoading: isLoading ?? this.isLoading,
      reachAtEnd: reachAtEnd ?? this.reachAtEnd,
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }
}
