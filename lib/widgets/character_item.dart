import 'package:flutter/material.dart';

import 'package:rick_and_morty/models/characters_model.dart';

class CharacterItem extends StatelessWidget {
  final CharactersModel character;
  const CharacterItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.fromSTEB(8, 8, 8, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),

      child: InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          '/detailCharacters',
          arguments: character,
        ),
        child: GridTile(
          footer: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            color: Colors.black54,
            alignment: Alignment.bottomCenter,
            child: Text(
              "${character.name}",
              style: const TextStyle(
                height: 1.3,
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
          child: Container(
            color: Colors.grey,
            child: character.image!.isNotEmpty
                ? FadeInImage.assetNetwork(
                    width: double.infinity,
                    height: double.infinity,
                    placeholder: "assets/images/Loader.gif",
                    image: character.image!,
                    fit: BoxFit.cover,
                  )
                : Image.asset("assets/images/m.jpg"),
          ),
        ),
      ),
    );
  }
}
