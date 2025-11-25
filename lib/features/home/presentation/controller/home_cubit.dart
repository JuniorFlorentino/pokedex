import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/features/home/domain/usecases/pokedex_usecase.dart';
import 'package:pokedex/features/home/presentation/controller/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final PokedexUsecase pokedexUsecase;

  HomeCubit({required this.pokedexUsecase}) : super(const HomeInitial());

  Future<void> loadPokedex() async {
    print('loadPokedex');
    try {
      emit(const HomeLoading());
      final pokemons = await pokedexUsecase.getPokedex();
      print(pokemons);
      emit(HomeSuccess(pokemons));
    } catch (e) {
      print(e);
      emit(HomeError(e.toString()));
    }
  }
}

