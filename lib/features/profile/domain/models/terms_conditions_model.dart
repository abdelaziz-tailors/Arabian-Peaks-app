class TermsConditionsModel {
  TermsConditionsModel({
    required this.status,
    required this.message,
    required this.data,
  });
  late final int status;
  late final String message;
  late final Data data;

  TermsConditionsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = Data.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final dataToParse = <String, dynamic>{};
    dataToParse['status'] = status;
    dataToParse['message'] = message;
    dataToParse['data'] = data.toJson();
    return dataToParse;
  }
}

class Data {
  Data({required this.id, required this.title, required this.description});
  late final int id;
  late final String title;
  late final String description;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    return data;
  }
}
