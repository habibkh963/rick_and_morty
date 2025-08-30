import 'package:hive/hive.dart';

part 'character_model.g.dart';

@HiveType(typeId: 0)
class CharacterModel extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String image;

  @HiveField(3)
  final String gender;

  @HiveField(4)
  final String status;

  @HiveField(5)
  final String locationName;

  @HiveField(6)
  final DateTime addedAt;

  CharacterModel({
    required this.id,
    required this.name,
    required this.image,
    required this.gender,
    required this.status,
    required this.locationName,
    required this.addedAt,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      gender: json['gender'] ?? '',
      status: json['status'] ?? '',
      locationName: json['location']?['name'] ?? '',
      addedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'gender': gender,
      'status': status,
      'location': {'name': locationName},
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CharacterModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
