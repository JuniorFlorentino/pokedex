import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

void main() {
  group('PokedexEntity', () {
    test('deve criar uma instância com todos os campos', () {
      // Arrange & Act
      final entity = PokedexEntity(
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
      );

      // Assert
      expect(entity.id, equals(1));
      expect(entity.num, equals('001'));
      expect(entity.name, equals('Bulbasaur'));
      expect(entity.img, equals('https://example.com/bulbasaur.png'));
      expect(entity.type, equals(['Grass', 'Poison']));
      expect(entity.height, equals('0.71 m'));
      expect(entity.weight, equals('6.9 kg'));
      expect(entity.candy, equals('Bulbasaur Candy'));
      expect(entity.candyCount, equals(25));
      expect(entity.egg, equals('2 km'));
      expect(entity.spawnChance, equals(0.69));
      expect(entity.avgSpawns, equals(69));
      expect(entity.spawnTime, equals('20:00'));
      expect(entity.multipliers, equals([1.58]));
      expect(entity.weaknesses, equals(['Fire', 'Ice', 'Flying', 'Psychic']));
      expect(entity.nextEvolution, equals([]));
    });

    test('deve criar uma instância com valores null', () {
      // Arrange & Act
      final entity = PokedexEntity(
        id: null,
        num: null,
        name: null,
        img: null,
        type: [],
        height: null,
        weight: null,
        candy: null,
        candyCount: null,
        egg: '',
        spawnChance: null,
        avgSpawns: null,
        spawnTime: null,
        multipliers: [],
        weaknesses: [],
        nextEvolution: null,
      );

      // Assert
      expect(entity.id, isNull);
      expect(entity.num, isNull);
      expect(entity.name, isNull);
      expect(entity.img, isNull);
      expect(entity.type, isEmpty);
      expect(entity.height, isNull);
      expect(entity.weight, isNull);
      expect(entity.candy, isNull);
      expect(entity.candyCount, isNull);
      expect(entity.egg, equals(''));
      expect(entity.spawnChance, isNull);
      expect(entity.avgSpawns, isNull);
      expect(entity.spawnTime, isNull);
      expect(entity.multipliers, isEmpty);
      expect(entity.weaknesses, isEmpty);
      expect(entity.nextEvolution, isNull);
    });

    group('fromJson', () {
      test('deve criar uma instância a partir de JSON completo', () {
        // Arrange
        final json = {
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
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.id, equals(1));
        expect(entity.num, equals('001'));
        expect(entity.name, equals('Bulbasaur'));
        expect(entity.img, equals('https://example.com/bulbasaur.png'));
        expect(entity.type, equals(['Grass', 'Poison']));
        expect(entity.height, equals('0.71 m'));
        expect(entity.weight, equals('6.9 kg'));
        expect(entity.candy, equals('Bulbasaur Candy'));
        expect(entity.candyCount, equals(25));
        expect(entity.egg, equals('2 km'));
        expect(entity.spawnChance, equals(0.69));
        expect(entity.avgSpawns, equals(69));
        expect(entity.spawnTime, equals('20:00'));
        expect(entity.multipliers, equals([1.58]));
        expect(entity.weaknesses, equals(['Fire', 'Ice', 'Flying', 'Psychic']));
        expect(entity.nextEvolution, equals([]));
      });

      test('deve criar uma instância a partir de JSON com valores null', () {
        // Arrange
        final json = {
          'id': null,
          'num': null,
          'name': null,
          'img': null,
          'type': null,
          'height': null,
          'weight': null,
          'candy': null,
          'candy_count': null,
          'egg': null,
          'spawn_chance': null,
          'avg_spawns': null,
          'spawn_time': null,
          'multipliers': null,
          'weaknesses': null,
          'next_evolution': null,
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.id, isNull);
        expect(entity.num, isNull);
        expect(entity.name, isNull);
        expect(entity.img, isNull);
        expect(entity.type, isEmpty);
        expect(entity.height, isNull);
        expect(entity.weight, isNull);
        expect(entity.candy, isNull);
        expect(entity.candyCount, isNull);
        expect(entity.egg, equals(''));
        expect(entity.spawnChance, isNull);
        expect(entity.avgSpawns, isNull);
        expect(entity.spawnTime, isNull);
        expect(entity.multipliers, isEmpty);
        expect(entity.weaknesses, isEmpty);
        expect(entity.nextEvolution, isNull);
      });

      test('deve converter id de double para int', () {
        // Arrange
        final json = {
          'id': 1.0,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.id, equals(1));
        expect(entity.id, isA<int>());
      });

      test('deve converter spawn_chance de int para double', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 1,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.spawnChance, equals(1.0));
        expect(entity.spawnChance, isA<double>());
      });

      test('deve converter multipliers de int para double', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': [1, 2, 3],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.multipliers, equals([1.0, 2.0, 3.0]));
        expect(entity.multipliers[0], isA<double>());
        expect(entity.multipliers[1], isA<double>());
        expect(entity.multipliers[2], isA<double>());
      });

      test('deve lidar com multipliers contendo null', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': [1.58, null, 2.5],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.multipliers.length, equals(3));
        expect(entity.multipliers[0], equals(1.58));
        expect(entity.multipliers[1], isNull);
        expect(entity.multipliers[2], equals(2.5));
      });

      test('deve lidar com type contendo null', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': ['Grass', null, 'Poison'],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.type.length, equals(3));
        expect(entity.type[0], equals('Grass'));
        expect(entity.type[1], isNull);
        expect(entity.type[2], equals('Poison'));
      });

      test('deve usar string vazia para egg quando null', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': null,
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.egg, equals(''));
      });

      test('deve converter candy_count de double para int', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25.0,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.candyCount, equals(25));
        expect(entity.candyCount, isA<int>());
      });

      test('deve converter avg_spawns de double para int', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69.0,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.avgSpawns, equals(69));
        expect(entity.avgSpawns, isA<int>());
      });

      test('deve lidar com JSON parcial (apenas campos obrigatórios)', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.id, equals(1));
        expect(entity.name, equals('Bulbasaur'));
        expect(entity.nextEvolution, isNull);
      });

      test('deve lidar com next_evolution como lista vazia', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.nextEvolution, isNotNull);
        expect(entity.nextEvolution, isEmpty);
      });

      test('deve lidar com next_evolution com dados', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <Map<String, dynamic>>[
            {'num': '002', 'name': 'Ivysaur'}
          ],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.nextEvolution, isNotNull);
        expect(entity.nextEvolution?.length, equals(1));
        expect(entity.nextEvolution?[0], isA<Map<String, dynamic>>());
      });

      test('deve retornar null para id quando valor não é numérico', () {
        // Arrange
        final json = {
          'id': 'invalid',
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 25,
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.id, isNull);
      });

      test('deve retornar null para candy_count quando valor não é numérico', () {
        // Arrange
        final json = {
          'id': 1,
          'num': '001',
          'name': 'Bulbasaur',
          'img': 'https://example.com/bulbasaur.png',
          'type': <String?>[],
          'height': '0.71 m',
          'weight': '6.9 kg',
          'candy': 'Bulbasaur Candy',
          'candy_count': 'invalid',
          'egg': '2 km',
          'spawn_chance': 0.69,
          'avg_spawns': 69,
          'spawn_time': '20:00',
          'multipliers': <double?>[],
          'weaknesses': <String?>[],
          'next_evolution': <dynamic>[],
        };

        // Act
        final entity = PokedexEntity.fromJson(json);

        // Assert
        expect(entity.candyCount, isNull);
      });
    });
  });
}

