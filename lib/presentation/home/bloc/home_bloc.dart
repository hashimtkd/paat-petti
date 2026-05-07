import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/data/repositories/jamendo_service_repository_impl.dart';
import 'package:paat_petti/presentation/home/bloc/home_event.dart';
import 'package:paat_petti/presentation/home/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final JamendoServiceRepositoryImpl repository;

  HomeBloc({required this.repository}) : super(HomeInitialState()) {
    on<FetchSongEvent>((event, emit) async {
      emit(HomeLoadingState());

      try {
        final songModelList = await repository.fetchSong();
        emit(HomeSuccessState(songModelList: songModelList));
      } catch (e) {
        emit(HomeErrorState(errorMessage: e.toString()));
      }
    });
  }
}
