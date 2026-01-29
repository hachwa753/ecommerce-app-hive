import 'package:ecommerceapp/features/presentation/cubits/nav_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavCubit extends Cubit<NavState> {
  NavCubit() : super(NavState());

  void selectedIndex(int selectedIndex) {
    emit(state.copyWith(selectedIndex: selectedIndex));
  }
}
