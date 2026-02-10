class AllDepartmentsModel {
  int? status;
  String? message;
  List<AllDepartments>? allDepartments;

  AllDepartmentsModel({this.status, this.message, this.allDepartments});

  AllDepartmentsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      allDepartments = <AllDepartments>[];
      json['data'].forEach((v) {
        allDepartments!.add(AllDepartments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (allDepartments != null) {
      data['data'] = allDepartments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllDepartments {
  int? id;
  String? name;
  String? description;
  String? createdAt;
  String? updatedAt;
  int? employeesCount;
  Company? company;

  AllDepartments({
    this.id,
    this.name,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.employeesCount,
    this.company,
  });

  AllDepartments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeesCount = json['employeesCount'];
    company =
        json['company'] != null ? Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['employeesCount'] = employeesCount;
    if (company != null) {
      data['company'] = company!.toJson();
    }
    return data;
  }
}

class Company {
  int? id;
  String? name;

  Company({this.id, this.name});

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    return data;
  }
}
