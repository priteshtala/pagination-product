import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqlight_demo/core/database_helper.dart';
import 'package:sqlight_demo/model/product_model.dart';

part 'favorite_cubit.dart';
part 'favorite_state.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  static const routeName = "/favorite-view";

  static Widget builder(BuildContext context) {
    return BlocProvider(create: (context) => FavoriteCubit(), child: const FavoriteView());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites")),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          if (state.favoriteProducts.isEmpty) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return const Center(child: Text("No favorites yet!"));
          }
          return ListView.builder(
            itemCount: state.favoriteProducts.length,
            itemBuilder: (context, index) {
              final product = state.favoriteProducts[index];
              return ListTile(
                title: Text(product.title ?? ""),
                subtitle: Text(product.description ?? ""),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () {
                    context.read<FavoriteCubit>().removeFavorite(product);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
