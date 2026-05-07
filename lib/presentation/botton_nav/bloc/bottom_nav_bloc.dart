import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_event.dart';
import 'package:paat_petti/presentation/botton_nav/bloc/bottom_nav_state.dart';
import 'package:paat_petti/presentation/botton_nav/controller/bottom_nav_controller.dart';

class BottomNavBloc extends Bloc<BottomNavEvent, BottomNavState> {
  BottomNavBloc() : super(BottomCurrentState(index: 0)) {
    on<BottomNavTabChangeEvent>((event, emit) {
      BottomNavController().changeScreen(event.index);
      emit(BottomCurrentState(index: event.index));
    });
  }
}
