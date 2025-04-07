import 'package:hive/hive.dart';

part 'region_model.g.dart';

@HiveType(typeId: 0)
class RegionModel extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String arabicTitle;

  @HiveField(3)
  int parentId;

  @HiveField(4)
  bool isActive;

  RegionModel({
    required this.id,
    required this.title,
    required this.arabicTitle,
    required this.parentId,
    required this.isActive,
  });

  factory RegionModel.fromJson(Map<String, dynamic> json) {
    return RegionModel(
      id: json['id'],
      title: json['title'],
      arabicTitle: json['arabicTitle'],
      parentId: json['parentId'],
      isActive: json['isActive'] == 1,
    );
  }
}
