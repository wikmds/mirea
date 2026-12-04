import '../models/cinema.dart';

abstract class CinemaState {}

class CinemaInitial extends CinemaState {}

class CinemaLoading extends CinemaState {}

class CinemaLoaded extends CinemaState {
  final List<Cinema> cinemas;
  final List<String> images;

  CinemaLoaded(this.cinemas, this.images);
}

class CinemaError extends CinemaState {
  final String message;

  CinemaError(this.message);
}