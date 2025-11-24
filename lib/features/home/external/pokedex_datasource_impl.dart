import 'package:pokedex/core/client/client_app.dart';
import 'package:pokedex/core/services/constants.dart';
import 'package:pokedex/features/home/data/datasource/pokedex_datasource.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

class PokedexDatasourceImpl implements PokedexDatasource {
  final ClientApp client;
  final String endpoint = '${Constants.baseUrl}pokedex.json';

  PokedexDatasourceImpl({required this.client});

  @override
  Future<List<PokedexEntity>> getPokedex() async {
    try {
      final response = await client.get(endpoint);
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}