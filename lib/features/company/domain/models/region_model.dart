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

  @HiveField(5)
  String? code;

  @HiveField(6)
  String? flag;

  @HiveField(7)
  int? phoneLength;

  @HiveField(8)
  int? phoneLengthWithZero;

  RegionModel({
    required this.id,
    required this.title,
    required this.arabicTitle,
    required this.parentId,
    required this.isActive,
    this.code,
    this.flag,
    this.phoneLength,
    this.phoneLengthWithZero,
  });

  factory RegionModel.fromJson(Map<String, dynamic> json) {
    return RegionModel(
      id: int.parse(json['id'].toString()),
      title: json['title'] ?? '',
      arabicTitle: json['arabicTitle'] ?? '',
      parentId: int.parse(json['parentId'].toString()),
      isActive: json['isActive'].toString() == '1',

      code: json['code'],
      flag: json['flag'],
      phoneLength: json['phoneLength'] != null
          ? int.tryParse(json['phoneLength'].toString())
          : null,
      phoneLengthWithZero: json['phoneLengthWithZero'] != null
          ? int.tryParse(json['phoneLengthWithZero'].toString())
          : null,
    );
  }
}