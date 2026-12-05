import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'cinema_database.g.dart';

@DataClassName('CinemaRow')
class Cinemas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get imagePath => text()();
}

@DataClassName('PosterRow')
class Posters extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get imagePath => text()();
}

@lazySingleton
@DriftDatabase(tables: [Cinemas, Posters])
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(driftDatabase(name: 'cinema_database'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();

      await batch((batch) {
        batch.insertAll(cinemas, [
          CinemasCompanion.insert(
            title: 'Кинопоиск',
            description:
            'Фильмы, сериалы и эксклюзивные проекты',
            imagePath: 'assets/cinema.jpg',
          ),
          CinemasCompanion.insert(
            title: 'Иви',
            description:
            'Российский онлайн-кинотеатр с большой библиотекой',
            imagePath: 'assets/cinema.jpg',
          ),
          CinemasCompanion.insert(
            title: 'Okko',
            description:
            'Фильмы, сериалы, спорт и телевидение',
            imagePath: 'assets/cinema.jpg',
          ),
          CinemasCompanion.insert(
            title: 'PREMIER',
            description:
            'Российские сериалы, шоу и фильмы',
            imagePath: 'assets/cinema.jpg',
          ),
        ]);

        batch.insertAll(posters, [
          PostersCompanion.insert(
            imagePath: 'assets/movie1.jpeg',
          ),
          PostersCompanion.insert(
            imagePath: 'assets/movie2.jpeg',
          ),
          PostersCompanion.insert(
            imagePath: 'assets/movie3.jpeg',
          ),
          PostersCompanion.insert(
            imagePath: 'assets/movie4.jpeg',
          ),
          PostersCompanion.insert(
            imagePath: 'assets/movie5.jpeg',
          ),
        ]);
      });
    },
  );
}