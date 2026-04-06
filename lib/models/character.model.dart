import 'package:hive/hive.dart';

part 'character.model.g.dart';

@HiveType(typeId: 0)
class Character extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String status;

  @HiveField(3)
  final String species;

  @HiveField(4)
  final String gender;

  @HiveField(5)
  final String image;

  @HiveField(6)
  final String locationName;

  @HiveField(7)
  final String originName;

  @HiveField(8)
  final List<String> episodeUrls;

  Character({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
    required this.image,
    required this.locationName,
    required this.originName,
    required this.episodeUrls,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      gender: json['gender'],
      image: json['image'],
      locationName: json['location']['name'],
      originName: json['origin']['name'],
      episodeUrls: List<String>.from(json['episode']),
    );
  }
}
