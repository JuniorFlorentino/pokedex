import 'package:dio/dio.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:pokedex/core/client/client_app.dart';
import 'package:pokedex/core/services/constants.dart';
import 'package:pokedex/features/home/data/datasource/pokedex_datasource.dart';
import 'package:pokedex/features/home/data/repositories/pokedex_repository_impl.dart';
import 'package:pokedex/features/home/domain/repositories/dokedex_repository.dart';
import 'package:pokedex/features/home/domain/usecases/pokedex_usecase.dart';
import 'package:pokedex/features/home/external/pokedex_datasource_impl.dart';
import 'package:pokedex/features/home/presentation/controller/home_cubit.dart';
import 'package:pokedex/features/home/presentation/pages/home_page.dart';

class AppModule extends Module {
  @override
  void binds(i) {
    // Dio
    i.addSingleton<Dio>(
      () => Dio(BaseOptions(baseUrl: Constants.baseUrl)),
    );
    
    // Client
    i.addSingleton<ClientApp>(ClientAppImpl.new);
    
    // Datasource
    i.addSingleton<PokedexDatasource>(PokedexDatasourceImpl.new);
    
    // Repository
    i.addSingleton<PokedexRepository>(PokedexRepositoryImpl.new);
    
    // Usecase
    i.addSingleton<PokedexUsecase>(PokedexUsecaseImpl.new);
    
    // Cubit
    i.addSingleton<HomeCubit>(HomeCubit.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => HomePage());
  }
}
