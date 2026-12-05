class CatModel {
  final String id;
  final String name;
  final String? description;
  final String? temperament;
  final String? origin;
  final String? lifeSpan;
  final String? weightMetric;
  final String? imageUrl;
  final bool hypoallergenic;
  final bool indoor;

  // Trait scores, 1 to 5
  final int affection;
  final int energy;
  final int intelligence;
  final int childFriendly;
  final int dogFriendly;
  final int shedding;

  const CatModel({
    required this.id,
    required this.name,
    this.description,
    this.temperament,
    this.origin,
    this.lifeSpan,
    this.weightMetric,
    this.imageUrl,
    this.hypoallergenic = false,
    this.indoor = false,
    this.affection = 0,
    this.energy = 0,
    this.intelligence = 0,
    this.childFriendly = 0,
    this.dogFriendly = 0,
    this.shedding = 0,
  });

  factory CatModel.fromJson(Map<String, dynamic> j) {
    final image = j['image'] as Map<String, dynamic>?;
    final weight = j['weight'] as Map<String, dynamic>?;
    final refId = j['reference_image_id'] as String?;

    int n(String key) => (j[key] as num?)?.toInt() ?? 0;

    return CatModel(
      id: j['id'] as String,
      name: j['name'] as String,
      description: j['description'] as String?,
      temperament: j['temperament'] as String?,
      origin: j['origin'] as String?,
      lifeSpan: j['life_span'] as String?,
      weightMetric: weight?['metric'] as String?,
      // Some breeds have no `image` object; fall back to the reference image id.
      imageUrl: (image?['url'] as String?) ??
          (refId != null ? 'https://cdn2.thecatapi.com/images/$refId.jpg' : null),
      hypoallergenic: n('hypoallergenic') == 1,
      indoor: n('indoor') == 1,
      affection: n('affection_level'),
      energy: n('energy_level'),
      intelligence: n('intelligence'),
      childFriendly: n('child_friendly'),
      dogFriendly: n('dog_friendly'),
      shedding: n('shedding_level'),
    );
  }
}