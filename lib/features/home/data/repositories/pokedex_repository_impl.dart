import 'package:pokedex/features/home/data/datasource/pokedex_datasource.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';
import 'package:pokedex/features/home/domain/repositories/dokedex_repository.dart';

class PokedexRepositoryImpl implements PokedexRepository {
  final PokedexDatasource datasource;

  PokedexRepositoryImpl({required this.datasource});

  @override
  Future<List<PokedexEntity?>> getPokedex() async {
    try {
      final response = await datasource.getPokedex();
      return response;
    } catch (e) {
      rethrow;
    }
  }
}