part of 'home_view.dart';

final class HomeState extends Equatable {
  final int currentIndex;

  @override
  List<Object?> get props => [currentIndex];

  const HomeState({this.currentIndex = 0});

  HomeState copyWith({int? currentIndex}) {
    return HomeState(currentIndex: currentIndex ?? this.currentIndex);
  }
}
