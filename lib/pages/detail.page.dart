import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:rick_and_morty_app/models/character.model.dart';

class DetailPage extends StatefulWidget {
  final Character character;
  const DetailPage({super.key, required this.character});

  @override
  State<DetailPage> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailPage> {
  Color _tagColor = const Color(0xFF888888);

  @override
  void initState() {
    super.initState();
    _loadColor();
  }

  Future<void> _loadColor() async {
    try {
      final generator = await PaletteGenerator.fromImageProvider(
        NetworkImage(widget.character.image),
        size: const Size(200, 200),
        maximumColorCount: 20,
      );

      final color =
          generator.lightVibrantColor?.color ??
          generator.vibrantColor?.color ??
          generator.lightMutedColor?.color ??
          generator.dominantColor?.color ??
          generator.mutedColor?.color ??
          const Color(0xFF888888);

      final hsl = HSLColor.fromColor(color);
      final adjusted = hsl
          .withLightness(hsl.lightness.clamp(0.55, 0.80))
          .toColor();

      if (mounted) setState(() => _tagColor = adjusted);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.character;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                  key: const Key("imageDetails"),
                  imageUrl: c.image,
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: CircleAvatar(
                      backgroundColor: Colors.black54,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      '${c.name.toUpperCase()} | #${c.id}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Center(
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        _Tag(label: c.status, color: _tagColor),
                        _Tag(label: c.species, color: _tagColor),
                        _Tag(label: c.gender, color: _tagColor),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  _InfoRow(
                    label: 'Última localização conhecida:',
                    value: c.locationName,
                  ),
                  const SizedBox(height: 20),
                  _InfoRow(label: 'Local de origem:', value: c.originName),
                  const SizedBox(height: 20),
                  _InfoRow(
                    label: 'Quantidades de vezes que apareceu:',
                    value: '${c.episodeUrls.length} episódios',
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

class _Tag extends StatelessWidget {
  final String label;
  final Color color;

  const _Tag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF535252),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 16)),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
