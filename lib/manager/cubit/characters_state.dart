part of 'characters_cubit.dart';

@immutable
sealed class CharactersState extends Equatable {
  @override
  List<Object> get props => [];
}

final class CharactersLoading extends CharactersState {}

final class CharactersLoaded extends CharactersState {
  final List<CharactersModel> characters;
  CharactersLoaded(this.characters);
  @override
  List<Object> get props => [characters];
}

final class CharactersError extends CharactersState {
  final String message;
  CharactersError(this.message);
  @override
  List<Object> get props => [message];
}
