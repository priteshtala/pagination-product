part of 'home_view.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(super.initialState);

  void onSelectedTab(int value) {
    emit(state.copyWith(currentIndex: value));
  }
}
