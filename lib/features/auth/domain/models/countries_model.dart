class CountriesModel {
  int? status;
  String? message;
  List<Data>? data;

  CountriesModel({this.status, this.message, this.data});

  CountriesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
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
  String? isActive;
  String? code;
  String? flag;
  String? phoneLength;
  String? phoneLengthWithZero;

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
    parentId = json['parentId'];
    isActive = json['isActive'];
    code = json['code'];
    flag = json['flag'];
    phoneLength = json['phoneLength'];
    phoneLengthWithZero = json['phoneLengthWithZero'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['arabicTitle'] = arabicTitle;
    data['parentId'] = parentId;
    data['isActive'] = isActive;
    data['code'] = code;
    data['flag'] = flag;
    data['phoneLength'] = phoneLength;
    data['phoneLengthWithZero'] = phoneLengthWithZero;
    return data;
  }
}
