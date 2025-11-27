import '../entities/pokedex_entity.dart';

abstract class PokedexRepository {
  Future<List<PokedexEntity?>> getPokedex();
}
