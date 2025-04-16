class GetTheContriesModel {
  int? status;
  String? message;
  List<Data>? data;

  GetTheContriesModel({this.status, this.message, this.data});

  GetTheContriesModel.fromJson(Map<String, dynamic> json) {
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

  Data({this.id, this.title, this.arabicTitle, this.parentId, this.isActive});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    arabicTitle = json['arabicTitle'];
    parentId = json['parentId'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['arabicTitle'] = this.arabicTitle;
    data['parentId'] = this.parentId;
    data['isActive'] = this.isActive;
    return data;
  }
}
