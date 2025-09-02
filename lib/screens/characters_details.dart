import 'package:flutter/material.dart';
import 'package:rick_and_morty/models/characters_model.dart';

class CharactersDetails extends StatelessWidget {
  final CharactersModel character;
  const CharactersDetails({super.key, required this.character});

  Widget buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 600,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.grey,
      flexibleSpace: FlexibleSpaceBar(
        // centerTitle: true,
        title: Text(
          character.name!,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          // textAlign: TextAlign.start
        ),
        background: Hero(
          tag: character.id!,
          child: Image.network(character.image!, fit: BoxFit.fill),
        ),
      ),
    );
  }

  Widget characterInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDivider(double endIndent) {
    return Divider(
      endIndent: endIndent,
      height: 30,
      color: Colors.yellow,
      thickness: 2,
    );
  }

  List<dynamic> extractEpisodeNumbers(List<dynamic>? episodes) {
    return character.episodes!.map((episode) {
      return episode.split('/').last;
    }).toList();
  }

  String formatEpisodes(List<dynamic>? episodes) {
    List episodeNumbers = extractEpisodeNumbers(episodes);
    return episodeNumbers.join(' / ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: CustomScrollView(
        slivers: [
          buildSliverAppBar(),

          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: const EdgeInsets.fromLTRB(14, 14, 14, 0),
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    characterInfo("Human or Alien:  ", character.humanOrAlien!),
                    buildDivider(220),
                    characterInfo("Gender:  ", character.gender!),
                    buildDivider(290),
                    characterInfo("Status:  ", character.status!),
                    buildDivider(295),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          characterInfo(
                            "Episodes:  ",
                            formatEpisodes(character.episodes),
                          ),
                          // buildDivider(275)
                        ],
                      ),
                    ),
                    // const SizedBox(height: 20,),
                    buildDivider(275),

                    //           Text(character.status!,
                    // style: TextStyle(
                    //   color: MyColors.myWhite,
                    //   fontWeight: FontWeight.bold
                    // ),),
                    //           Text(character.humanOrAlien!,
                    // style: TextStyle(
                    //   color: MyColors.myWhite,
                    //   fontWeight: FontWeight.bold
                    // ),)
                  ],
                ),
              ),

              const SizedBox(height: 500),
            ]),
          ),
        ],
      ),
    );
  }
}
