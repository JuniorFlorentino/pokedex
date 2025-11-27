import '../../domain/entities/pokedex_entity.dart';
import '../../domain/repositories/pokedex_repository.dart';
import '../datasource/pokedex_datasource.dart';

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
