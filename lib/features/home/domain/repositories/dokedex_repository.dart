import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

abstract class PokedexRepository {
  Future<List<PokedexEntity?>> getPokedex();
}