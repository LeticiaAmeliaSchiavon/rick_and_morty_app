import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/pages/detail.page.dart';
import 'package:rick_and_morty_app/widgets/dominant_color_mixin.widget.dart';

class CharacterGridCard extends StatefulWidget {
  final Character character;
  const CharacterGridCard({super.key, required this.character});

  @override
  State<CharacterGridCard> createState() => _CharacterGridCardState();
}

class _CharacterGridCardState extends State<CharacterGridCard>
    with DominantColorMixin {
  @override
  void initState() {
    super.initState();
    loadColor(widget.character.image);
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.character;

    return GestureDetector(
      key: const Key("gridCard"),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailPage(character: c)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(top: 15, bottom: 5),
                child: Text(
                  '${c.id}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF5A5A5A),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            Expanded(
              child: CachedNetworkImage(
                key: const Key("imageGridCard"),
                imageUrl: c.image,
                width: 130,
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
              child: Text(
                c.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                  color: Color(0xFF2C2C2C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
