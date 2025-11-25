import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:pokedex/core/client/client_app.dart';
import 'package:pokedex/core/services/constants.dart';
import 'package:pokedex/features/home/data/datasource/pokedex_datasource.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

class PokedexDatasourceImpl implements PokedexDatasource {
  final ClientApp client;
  final String endpoint = '${Constants.baseUrl}pokedex.json';

  PokedexDatasourceImpl({required this.client});

  @override
  Future<List<PokedexEntity?>> getPokedex() async {
    List<PokedexEntity?> pokemonList = [];
    try {
      final response = await client.get(endpoint) as Response;
    
      dynamic data = response.data;
      if (data is String) {
        data = jsonDecode(data);
      }
      
      if (data is! Map<String, dynamic>) {
        throw Exception('Resposta inválida: esperado Map, recebido ${data.runtimeType}');
      }
      
      final pokemonArray = data['pokemon'] as List<dynamic>? ?? [];
      
      for (var json in pokemonArray) {
        if (json is Map<String, dynamic>) {
          pokemonList.add(PokedexEntity.fromJson(json));
        }
      }

      return pokemonList;
    } catch (e) {
      print('Erro ao buscar pokedex: $e');
      rethrow;
    }
  }
}