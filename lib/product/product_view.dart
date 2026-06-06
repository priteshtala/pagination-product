import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqlight_demo/core/api_repository.dart';
import 'package:sqlight_demo/core/database_helper.dart';
import 'package:sqlight_demo/model/product_model.dart';

part 'product_cubit.dart';
part 'product_state.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  static const routeName = "/product-view";

  static Widget builder(BuildContext context) {
    return BlocProvider(create: (context) => ProductCubit(ProductState()), child: ProductView());
  }

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      context.read<ProductCubit>().onScrollEnd();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if(state.productList.isEmpty){
          if(state.isLoading){
            return Center(child: CircularProgressIndicator());
          }
          return Center(child: Text("No data"),);
        }
        return Scaffold(
          appBar: AppBar(
            title: const Text("Product details"),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              await context.read<ProductCubit>().onRefresh();
            },
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: state.productList.length,
                    itemBuilder: (context, index) {
                      final product = state.productList[index];
                      final isFavorite = state.favoriteIds.contains(product.id);
                      
                      return ListTile(
                        title: Text(product.title ?? ""),
                        subtitle: Text(product.description ?? ""),
                        trailing: IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : null,
                          ),
                          onPressed: () {
                            context.read<ProductCubit>().toggleFavorite(product);
                          },
                        ),
                      );
                    },
                  ),
                ),
                Builder(
                  builder: (context) {
                    if (state.isLoading && state.productList.isNotEmpty) {
                      return const Center(
                        child: Padding(padding: EdgeInsets.all(16.0), child: CircularProgressIndicator()),
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
