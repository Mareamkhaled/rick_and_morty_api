import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../models/characters_model.dart';
import '../../networks/api_service.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit(this.apiService) : super(CharactersLoading());
  ApiService apiService = ApiService();

  getCharacters() async {
    try {
      emit(CharactersLoading());
      final characters = await apiService.getNews();
      emit(CharactersLoaded(characters));
    } catch (e) {
      emit(CharactersError(e.toString()));
    }
  }
}
