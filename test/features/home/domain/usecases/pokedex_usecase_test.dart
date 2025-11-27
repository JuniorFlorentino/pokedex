import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';
import 'package:pokedex/features/home/domain/repositories/pokedex_repository.dart';
import 'package:pokedex/features/home/domain/usecases/pokedex_usecase.dart';

class MockPokedexRepository extends Mock implements PokedexRepository {}

void main() {
  late PokedexUsecaseImpl usecase;
  late MockPokedexRepository mockRepository;

  setUp(() {
    mockRepository = MockPokedexRepository();
    usecase = PokedexUsecaseImpl(repository: mockRepository);
  });

  group('PokedexUsecaseImpl', () {
    test(
      'deve retornar uma lista de PokedexEntity  getPokedex é chamado com sucesso',
      () async {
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

        when(
          () => mockRepository.getPokedex(),
        ).thenAnswer((_) async => expectedPokemon);

        final result = await usecase.getPokedex();

        expect(result, equals(expectedPokemon));
        expect(result.length, equals(2));
        expect(result[0]?.name, equals('Bulbasaur'));
        expect(result[1]?.name, equals('Ivysaur'));
        verify(() => mockRepository.getPokedex()).called(1);
      },
    );

    test('deve retornar uma lista vazia quando não há pokemons', () async {
      when(
        () => mockRepository.getPokedex(),
      ).thenAnswer((_) async => <PokedexEntity?>[]);

      final result = await usecase.getPokedex();

      expect(result, isEmpty);
      verify(() => mockRepository.getPokedex()).called(1);
    });

    test('deve propagar exceção quando repository lança uma exceção', () async {
      final exception = Exception('Erro ao buscar pokedex');
      when(() => mockRepository.getPokedex()).thenThrow(exception);

      expect(() => usecase.getPokedex(), throwsA(isA<Exception>()));
      verify(() => mockRepository.getPokedex()).called(1);
    });

    test(
      'deve retornar lista com null quando repository retorna lista com null',
      () async {
        when(
          () => mockRepository.getPokedex(),
        ).thenAnswer((_) async => [null, null]);

        final result = await usecase.getPokedex();

        expect(result.length, equals(2));
        expect(result[0], isNull);
        expect(result[1], isNull);
        verify(() => mockRepository.getPokedex()).called(1);
      },
    );
  });
}
