import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:rick_and_morty_app/models/character.model.dart';
import 'package:rick_and_morty_app/pages/detail.page.dart';
import 'package:rick_and_morty_app/widgets/dominant_color_mixin.widget.dart';
import 'package:rick_and_morty_app/widgets/status_dot.widget.dart';

class CharacterListCard extends StatefulWidget {
  final Character character;
  const CharacterListCard({super.key, required this.character});

  @override
  State<CharacterListCard> createState() => _CharacterListCardState();
}

class _CharacterListCardState extends State<CharacterListCard>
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
      key: const Key("listCard"),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailPage(character: c)),
      ),
      child: Container(
        height: 150,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              child: CachedNetworkImage(
                key: const Key("imageListCard"),
                imageUrl: c.image,
                width: 130,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 24,
                      color: Color(0xFF2C2C2C),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      StatusDot(status: c.status),
                      const SizedBox(width: 6),
                      Text(
                        '${c.status} - ${c.species}',
                        style: const TextStyle(
                          color: Color(0xFF4A4A4A),
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    c.gender,
                    style: const TextStyle(
                      color: Color(0xFF4A4A4A),
                      fontSize: 18,
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      '${c.id}',
                      style: const TextStyle(
                        color: Color(0xFF7A7A7A),
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
