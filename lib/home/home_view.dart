import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqlight_demo/favorite/favorite_view.dart';
import 'package:sqlight_demo/product/product_view.dart';

part 'home_cubit.dart';
part 'home_state.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  static const routeName = "/";

  static Widget builder(BuildContext context) {
    return BlocProvider(create: (context) => HomeCubit(HomeState()), child: HomeView());
  }

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  HomeCubit get cubit => BlocProvider.of<HomeCubit>(context);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.currentIndex,
            onTap: cubit.onSelectedTab,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "favorite"),
            ],
          ),
          body: Builder(
            builder: (context) {
              return (state.currentIndex == 0) ? ProductView.builder(context) : FavoriteView.builder(context);
            },
          ),
        );
      },
    );
  }
}
