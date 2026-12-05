import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../data/cinema_repository.dart';
import 'cinema_event.dart';
import 'cinema_state.dart';

@injectable
class CinemaBloc extends Bloc<CinemaEvent, CinemaState> {
  final CinemaRepository repository;

  CinemaBloc(this.repository) : super(CinemaInitial()) {
    on<LoadCinemas>((event, emit) async {
      emit(CinemaLoading());

      try {
        final cinemas = await repository.fetchCinemas();
        final images = await repository.fetchPosters();

        emit(CinemaLoaded(cinemas, images));
      } catch (e) {
        emit(CinemaError('Не удалось загрузить данные'));
      }
    });
  }
}