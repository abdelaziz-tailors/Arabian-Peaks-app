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
        allDepartments!.add(new AllDepartments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.allDepartments != null) {
      data['data'] = this.allDepartments!.map((v) => v.toJson()).toList();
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

  AllDepartments(
      {this.id,
        this.name,
        this.description,
        this.createdAt,
        this.updatedAt,
        this.employeesCount,
        this.company});

  AllDepartments.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    employeesCount = json['employeesCount'];
    company =
    json['company'] != null ? new Company.fromJson(json['company']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['employeesCount'] = this.employeesCount;
    if (this.company != null) {
      data['company'] = this.company!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
