import 'package:injectable/injectable.dart';
import '../models/cinema.dart';
import 'cinema_database.dart';

@lazySingleton
class CinemaRepository {
  final AppDatabase _db;

  CinemaRepository(this._db);

  Future<List<Cinema>> fetchCinemas() async {
    final rows = await _db.select(_db.cinemas).get();

    return rows.map((row) => Cinema(
      title: row.title,
      description: row.description,
      imagePath: row.imagePath,
    )).toList();
  }

  Future<List<String>> fetchPosters() async {
    final rows = await _db.select(_db.posters).get();

    return rows.map((row) => row.imagePath).toList();
  }
}