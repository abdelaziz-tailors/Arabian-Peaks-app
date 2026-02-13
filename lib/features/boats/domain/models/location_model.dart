class Locations {
  int? id;
  String? title;
  String? arabicTitle;
  String? parentId;
  String? isActive;

  Locations({
    this.id,
    this.title,
    this.arabicTitle,
    this.parentId,
    this.isActive,
  });

  Locations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    arabicTitle = json['arabicTitle'];
    parentId = json['parentId'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['arabicTitle'] = arabicTitle;
    data['parentId'] = parentId;
    data['isActive'] = isActive;
    return data;
  }
}
