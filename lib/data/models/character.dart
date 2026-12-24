/// One page of results from the `character` endpoint.
class CharacterPage {
  const CharacterPage({required this.characters, required this.hasMore});

  factory CharacterPage.fromJson(Map<String, dynamic> json) {
    final info = json['info'] as Map<String, dynamic>? ?? const {};
    final results = json['results'] as List<dynamic>? ?? const [];
    return CharacterPage(
      characters: results
          .map((item) => Character.fromJson(item as Map<String, dynamic>))
          .toList(),
      hasMore: info['next'] != null,
    );
  }

  static const empty = CharacterPage(characters: [], hasMore: false);

  final List<Character> characters;
  final bool hasMore;
}

class Character {
  const Character({
    required this.id,
    required this.name,
    this.status = '',
    this.species = '',
    this.type = '',
    this.gender = '',
    this.originName = '',
    this.locationName = '',
    this.image = '',
    this.created = '',
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    String text(Object? value) => value as String? ?? '';
    String nameOf(Object? place) =>
        text((place as Map<String, dynamic>?)?['name']);

    return Character(
      id: json['id'] as int,
      name: text(json['name']),
      status: text(json['status']),
      species: text(json['species']),
      type: text(json['type']),
      gender: text(json['gender']),
      originName: nameOf(json['origin']),
      locationName: nameOf(json['location']),
      image: text(json['image']),
      created: text(json['created']),
    );
  }

  final int id;
  final String name;
  final String status;
  final String species;
  final String type;
  final String gender;
  final String originName;
  final String locationName;
  final String image;
  final String created;
}
