// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:flutter_practice_5/bloc/cinema_bloc.dart' as _i28;
import 'package:flutter_practice_5/data/cinema_database.dart' as _i483;
import 'package:flutter_practice_5/data/cinema_repository.dart' as _i141;
import 'package:flutter_practice_5/theme/theme_cubit.dart' as _i609;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i609.ThemeCubit>(() => _i609.ThemeCubit());
    gh.lazySingleton<_i483.AppDatabase>(() => _i483.AppDatabase());
    gh.lazySingleton<_i141.CinemaRepository>(
      () => _i141.CinemaRepository(gh<_i483.AppDatabase>()),
    );
    gh.factory<_i28.CinemaBloc>(
      () => _i28.CinemaBloc(gh<_i141.CinemaRepository>()),
    );
    return this;
  }
}
