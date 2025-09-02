import 'package:dio/dio.dart';
import 'package:rick_and_morty/models/characters_model.dart';

class ApiService {
  var dio = Dio(
    BaseOptions(
      baseUrl: "https://rickandmortyapi.com/api/",
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  Future<List<CharactersModel>> getNews() async {
    var response = await dio.get('character');
    List characters = response.data['results'];

    return characters
        .map((character) => CharactersModel.fromJson(character))
        .toList();
  }
}
