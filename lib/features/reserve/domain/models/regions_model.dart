class RegionsModel {
  int? status;
  String? message;
  List<Data>? data;

  RegionsModel({this.status, this.message, this.data});

  RegionsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? arabicTitle;
  int? parentId;
  int? isActive;
  String? code;
  String? flag;
  int? phoneLength;
  int? phoneLengthWithZero;

  Data({
    this.id,
    this.title,
    this.arabicTitle,
    this.parentId,
    this.isActive,
    this.code,
    this.flag,
    this.phoneLength,
    this.phoneLengthWithZero,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    arabicTitle = json['arabicTitle'];

    // SAFELY parse string → int
    parentId = int.tryParse(json['parentId']?.toString() ?? '');
    isActive = int.tryParse(json['isActive']?.toString() ?? '');

    code = json['code'];
    flag = json['flag'];

    phoneLength = int.tryParse(json['phoneLength']?.toString() ?? '');
    phoneLengthWithZero =
        int.tryParse(json['phoneLengthWithZero']?.toString() ?? '');
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'arabicTitle': arabicTitle,
      'parentId': parentId,
      'isActive': isActive,
      'code': code,
      'flag': flag,
      'phoneLength': phoneLength,
      'phoneLengthWithZero': phoneLengthWithZero,
    };
  }
}
