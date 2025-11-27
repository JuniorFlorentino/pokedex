import '../entities/pokedex_entity.dart';
import '../repositories/pokedex_repository.dart';

abstract class PokedexUsecase {
  Future<List<PokedexEntity?>> getPokedex();
}

class PokedexUsecaseImpl implements PokedexUsecase {
  final PokedexRepository repository;

  PokedexUsecaseImpl({required this.repository});

  @override
  Future<List<PokedexEntity?>> getPokedex() async {
    final response = await repository.getPokedex();
    return response;
  }
}
