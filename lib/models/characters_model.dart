import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class CharactersModel extends Equatable {
  int? id;
  String? name;
  String? status;
  String? gender;
  String? humanOrAlien;
  String? image;
  List<dynamic>? episodes;

  CharactersModel({
    required this.id,
    required this.name,
    required this.status,
    required this.gender,
    required this.humanOrAlien,
    required this.image,
    required this.episodes,
  });

  CharactersModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    name = json["name"];
    status = json["status"];
    gender = json["gender"];
    image = json["image"];
    episodes = json["episode"];
    humanOrAlien = json["species"];
  }

  @override
  List<Object?> get props => [
    id,
    name,
    status,
    gender,
    humanOrAlien,
    image,
    episodes,
  ];
}
