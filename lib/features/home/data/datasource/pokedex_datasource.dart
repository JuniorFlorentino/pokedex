import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

abstract class PokedexDatasource {
  Future<List<PokedexEntity?>> getPokedex();
}
