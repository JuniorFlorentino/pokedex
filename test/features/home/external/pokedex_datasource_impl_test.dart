import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex/core/client/client_app.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';
import 'package:pokedex/features/home/external/pokedex_datasource_impl.dart';

class MockClientApp extends Mock implements ClientApp {}

void main() {
  late PokedexDatasourceImpl datasource;
  late MockClientApp mockClient;

  setUp(() {
    mockClient = MockClientApp();
    datasource = PokedexDatasourceImpl(client: mockClient);
  });

  group('PokedexDatasourceImpl', () {
    test(
      'deve retornar uma lista de PokedexEntity quando getPokedex é chamado com sucesso',
      () async {
        // Arrange
        final jsonResponse = {
          'pokemon': [
            {
              'id': 1,
              'num': '001',
              'name': 'Bulbasaur',
              'img': 'https://example.com/bulbasaur.png',
              'type': ['Grass', 'Poison'],
              'height': '0.71 m',
              'weight': '6.9 kg',
              'candy': 'Bulbasaur Candy',
              'candy_count': 25,
              'egg': '2 km',
              'spawn_chance': 0.69,
              'avg_spawns': 69,
              'spawn_time': '20:00',
              'multipliers': [1.58],
              'weaknesses': ['Fire', 'Ice', 'Flying', 'Psychic'],
              'next_evolution': <dynamic>[],
            },
            {
              'id': 2,
              'num': '002',
              'name': 'Ivysaur',
              'img': 'https://example.com/ivysaur.png',
              'type': ['Grass', 'Poison'],
              'height': '0.99 m',
              'weight': '13.0 kg',
              'candy': 'Bulbasaur Candy',
              'candy_count': 100,
              'egg': 'Not in Eggs',
              'spawn_chance': 0.042,
              'avg_spawns': 4.2,
              'spawn_time': '09:00',
              'multipliers': [1.2, 1.6],
              'weaknesses': ['Fire', 'Ice', 'Flying', 'Psychic'],
              'next_evolution': <dynamic>[],
            },
          ],
        };

        final response = Response(
          requestOptions: RequestOptions(),
          data: jsonResponse,
          statusCode: 200,
        );

        when(() => mockClient.get(any())).thenAnswer((_) async => response);

        final result = await datasource.getPokedex();

        expect(result, isA<List<PokedexEntity?>>());
        expect(result.length, equals(2));
        expect(result[0]?.id, equals(1));
        expect(result[0]?.name, equals('Bulbasaur'));
        expect(result[1]?.id, equals(2));
        expect(result[1]?.name, equals('Ivysaur'));
        verify(() => mockClient.get(any())).called(1);
      },
    );
    test(
      'deve retornar uma lista vazia quando não há pokemons no JSON',
      () async {
        final jsonResponse = {'pokemon': <dynamic>[]};

        final response = Response(
          requestOptions: RequestOptions(),
          data: jsonResponse,
          statusCode: 200,
        );

        when(() => mockClient.get(any())).thenAnswer((_) async => response);

        final result = await datasource.getPokedex();

        expect(result, isEmpty);
        verify(() => mockClient.get(any())).called(1);
      },
    );

    test('deve retornar lista vazia quando pokemon é null no JSON', () async {
      final jsonResponse = {'pokemon': null};

      final response = Response(
        requestOptions: RequestOptions(),
        data: jsonResponse,
        statusCode: 200,
      );

      when(() => mockClient.get(any())).thenAnswer((_) async => response);

      final result = await datasource.getPokedex();

      expect(result, isEmpty);
      verify(() => mockClient.get(any())).called(1);
    });

    test('deve decodificar JSON quando response.data é String', () async {
      final jsonResponse = {
        'pokemon': [
          {
            'id': 1,
            'num': '001',
            'name': 'Bulbasaur',
            'img': 'https://example.com/bulbasaur.png',
            'type': ['Grass', 'Poison'],
            'height': '0.71 m',
            'weight': '6.9 kg',
            'candy': 'Bulbasaur Candy',
            'candy_count': 25,
            'egg': '2 km',
            'spawn_chance': 0.69,
            'avg_spawns': 69,
            'spawn_time': '20:00',
            'multipliers': [1.58],
            'weaknesses': ['Fire', 'Ice', 'Flying', 'Psychic'],
            'next_evolution': <dynamic>[],
          },
        ],
      };

      final response = Response(
        requestOptions: RequestOptions(),
        data: jsonEncode(jsonResponse),
        statusCode: 200,
      );

      when(() => mockClient.get(any())).thenAnswer((_) async => response);

      final result = await datasource.getPokedex();

      expect(result.length, equals(1));
      expect(result[0]?.name, equals('Bulbasaur'));
      verify(() => mockClient.get(any())).called(1);
    });

    test('deve lançar exceção quando response.data não é Map', () async {
      // Arrange
      final response = Response(
        requestOptions: RequestOptions(),
        data: 'invalid data',
        statusCode: 200,
      );

      when(() => mockClient.get(any())).thenAnswer((_) async => response);

      expect(() => datasource.getPokedex(), throwsA(isA<Exception>()));
      verify(() => mockClient.get(any())).called(1);
    });

    test('deve ignorar itens que não são Map no array de pokemon', () async {
      final jsonResponse = {
        'pokemon': [
          {
            'id': 1,
            'num': '001',
            'name': 'Bulbasaur',
            'img': 'https://example.com/bulbasaur.png',
            'type': ['Grass', 'Poison'],
            'height': '0.71 m',
            'weight': '6.9 kg',
            'candy': 'Bulbasaur Candy',
            'candy_count': 25,
            'egg': '2 km',
            'spawn_chance': 0.69,
            'avg_spawns': 69,
            'spawn_time': '20:00',
            'multipliers': [1.58],
            'weaknesses': ['Fire', 'Ice', 'Flying', 'Psychic'],
            'next_evolution': <dynamic>[],
          },
          'invalid item',
          123,
        ],
      };

      final response = Response(
        requestOptions: RequestOptions(),
        data: jsonResponse,
        statusCode: 200,
      );

      when(() => mockClient.get(any())).thenAnswer((_) async => response);

      final result = await datasource.getPokedex();

      expect(result.length, equals(1));
      expect(result[0]?.name, equals('Bulbasaur'));
      verify(() => mockClient.get(any())).called(1);
    });

    test('deve propagar exceção quando client.get lança uma exceção', () async {
      final exception = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionTimeout,
      );

      when(() => mockClient.get(any())).thenThrow(exception);

      expect(() => datasource.getPokedex(), throwsA(isA<DioException>()));
      verify(() => mockClient.get(any())).called(1);
    });

    test('deve usar o endpoint correto', () async {
      final jsonResponse = {'pokemon': <dynamic>[]};

      final response = Response(
        requestOptions: RequestOptions(),
        data: jsonResponse,
        statusCode: 200,
      );

      when(() => mockClient.get(any())).thenAnswer((_) async => response);

      await datasource.getPokedex();

      verify(
        () => mockClient.get(any(that: contains('pokedex.json'))),
      ).called(1);
    });
  });
}
