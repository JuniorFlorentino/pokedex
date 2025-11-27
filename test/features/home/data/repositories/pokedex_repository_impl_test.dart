import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex/features/home/data/datasource/pokedex_datasource.dart';
import 'package:pokedex/features/home/data/repositories/pokedex_repository_impl.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

class MockPokedexDatasource extends Mock implements PokedexDatasource {}

void main() {
  late PokedexRepositoryImpl repository;
  late MockPokedexDatasource mockDatasource;

  setUp(() {
    mockDatasource = MockPokedexDatasource();
    repository = PokedexRepositoryImpl(datasource: mockDatasource);
  });

  group('PokedexRepositoryImpl', () {
    test('deve retornar uma lista de PokedexEntity quando getPokedex é chamado com sucesso', () async {
      // Arrange
      final expectedPokemon = [
        PokedexEntity(
          id: 1,
          num: '001',
          name: 'Bulbasaur',
          img: 'https://example.com/bulbasaur.png',
          type: ['Grass', 'Poison'],
          height: '0.71 m',
          weight: '6.9 kg',
          candy: 'Bulbasaur Candy',
          candyCount: 25,
          egg: '2 km',
          spawnChance: 0.69,
          avgSpawns: 69,
          spawnTime: '20:00',
          multipliers: [1.58],
          weaknesses: ['Fire', 'Ice', 'Flying', 'Psychic'],
          nextEvolution: [],
        ),
        PokedexEntity(
          id: 2,
          num: '002',
          name: 'Ivysaur',
          img: 'https://example.com/ivysaur.png',
          type: ['Grass', 'Poison'],
          height: '0.99 m',
          weight: '13.0 kg',
          candy: 'Bulbasaur Candy',
          candyCount: 100,
          egg: 'Not in Eggs',
          spawnChance: 0.042,
          avgSpawns: 4.2,
          spawnTime: '09:00',
          multipliers: [1.2, 1.6],
          weaknesses: ['Fire', 'Ice', 'Flying', 'Psychic'],
          nextEvolution: [],
        ),
      ];

      when(() => mockDatasource.getPokedex())
          .thenAnswer((_) async => expectedPokemon);

      // Act
      final result = await repository.getPokedex();

      // Assert
      expect(result, equals(expectedPokemon));
      expect(result.length, equals(2));
      expect(result[0]?.name, equals('Bulbasaur'));
      expect(result[1]?.name, equals('Ivysaur'));
      verify(() => mockDatasource.getPokedex()).called(1);
    });

    test('deve retornar uma lista vazia quando não há pokemons', () async {
      // Arrange
      when(() => mockDatasource.getPokedex())
          .thenAnswer((_) async => <PokedexEntity?>[]);

      // Act
      final result = await repository.getPokedex();

      // Assert
      expect(result, isEmpty);
      verify(() => mockDatasource.getPokedex()).called(1);
    });

    test('deve propagar exceção quando datasource lança uma exceção', () async {
      // Arrange
      final exception = Exception('Erro ao buscar pokedex');
      when(() => mockDatasource.getPokedex()).thenThrow(exception);

      // Act & Assert
      expect(() => repository.getPokedex(), throwsA(isA<Exception>()));
      verify(() => mockDatasource.getPokedex()).called(1);
    });

    test('deve propagar DioException quando datasource lança DioException', () async {
      // Arrange
      final dioException = Exception('Erro de conexão');
      when(() => mockDatasource.getPokedex()).thenThrow(dioException);

      // Act & Assert
      expect(() => repository.getPokedex(), throwsA(isA<Exception>()));
      verify(() => mockDatasource.getPokedex()).called(1);
    });

    test('deve retornar lista com null quando datasource retorna lista com null', () async {
      // Arrange
      when(() => mockDatasource.getPokedex())
          .thenAnswer((_) async => [null, null]);

      // Act
      final result = await repository.getPokedex();

      // Assert
      expect(result.length, equals(2));
      expect(result[0], isNull);
      expect(result[1], isNull);
      verify(() => mockDatasource.getPokedex()).called(1);
    });
  });
}

