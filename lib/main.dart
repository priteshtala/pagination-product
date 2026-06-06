import 'package:flutter/material.dart';
import 'package:sqlight_demo/home/home_view.dart';
import 'package:sqlight_demo/product/product_view.dart';
import 'package:sqlight_demo/favorite/favorite_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      routes: routes,
      initialRoute: HomeView.routeName,
      debugShowCheckedModeBanner: false,
    );
  }
}

Map<String, Widget Function(BuildContext)> routes = {
  HomeView.routeName : (context) => HomeView.builder(context),
  ProductView.routeName : (context) => ProductView.builder(context),
  FavoriteView.routeName : (context) => FavoriteView.builder(context),
};
