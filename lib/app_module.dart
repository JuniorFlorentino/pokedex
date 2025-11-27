import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'core/client/client_app.dart';
import 'core/services/constants.dart';
import 'features/home/data/datasource/pokedex_datasource.dart';
import 'features/home/data/repositories/pokedex_repository_impl.dart';
import 'features/home/domain/repositories/pokedex_repository.dart';
import 'features/home/domain/usecases/pokedex_usecase.dart';
import 'features/home/external/pokedex_datasource_impl.dart';
import 'features/home/presentation/controller/home_cubit.dart';
import 'features/home/presentation/pages/home_page.dart';

class AppModule extends Module {
  @override
  void binds(i) {
    i.addSingleton<Dio>(() => Dio(BaseOptions(baseUrl: Constants.baseUrl)));

    i.addSingleton<ClientApp>(ClientAppImpl.new);

    i.addSingleton<PokedexDatasource>(PokedexDatasourceImpl.new);

    i.addSingleton<PokedexRepository>(PokedexRepositoryImpl.new);

    i.addSingleton<PokedexUsecase>(PokedexUsecaseImpl.new);

    i.addSingleton<HomeCubit>(HomeCubit.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const HomePage());
  }
}
