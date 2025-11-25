class PokedexEntity {
  final int? id;
  final String? num;
  final String? name;
  final String? img;
  final List<String?> type;
  final String? height;
  final String? weight;
  final String? candy;
  final dynamic candyCount;
  final String egg;
  final dynamic spawnChance;
  final dynamic avgSpawns;
  final String? spawnTime;
  final List<double?> multipliers;
  final List<String?> weaknesses;
  final List<dynamic>? nextEvolution;

  PokedexEntity({
    required this.id,
    required this.num,
    required this.name,
    required this.img,
    required this.type,
    required this.height,
    required this.weight,
    required this.candy,
    required this.candyCount,
    required this.egg,
    required this.spawnChance,
    required this.avgSpawns,
    required this.spawnTime,
    required this.multipliers,
    required this.weaknesses,
   required this.nextEvolution,
  });

  factory PokedexEntity.fromJson(Map<String, dynamic> json) {
    // Helper function para converter num para int?
    int? toInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      if (value is double) return value.toInt();
      return null;
    }

    return PokedexEntity(
      id: toInt(json['id']),
      num: json['num'] as String?,
      name: json['name'] as String?,
      img: json['img'] as String?,
      type: (json['type'] as List<dynamic>?)?.cast<String?>() ?? [],
      height: json['height'] as String?,
      weight: json['weight'] as String?,
      candy: json['candy'] as String?,
      candyCount: toInt(json['candy_count']),
      egg: json['egg'] as String? ?? '',
      spawnChance: json['spawn_chance'] != null 
          ? (json['spawn_chance'] is int 
              ? (json['spawn_chance'] as int).toDouble() 
              : json['spawn_chance'] as double?)
          : null,
      avgSpawns: toInt(json['avg_spawns']),
      spawnTime: json['spawn_time'] as String?,
            multipliers: (json['multipliers'] as List<dynamic>?)?.map((e) {
              if (e == null) return null;
              if (e is int) return e.toDouble();
            return e as double?;
            }).toList() ?? [],
            weaknesses: (json['weaknesses'] as List<dynamic>?)?.cast<String?>() ?? [],
            nextEvolution: json['next_evolution'] as List<dynamic>?,
    );
  }
}