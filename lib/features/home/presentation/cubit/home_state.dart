import 'package:equatable/equatable.dart';
import 'package:pokedex/features/home/domain/entities/pokedex_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeSuccess extends HomeState {
  final List<PokedexEntity?> pokemons;

  const HomeSuccess(this.pokemons);

  @override
  List<Object?> get props => [pokemons];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

