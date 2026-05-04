class EmployeeInDepartmentModel {
  int? status;
  String? message;
  List<Employees>? employees;

  EmployeeInDepartmentModel({this.status, this.message, this.employees});

  EmployeeInDepartmentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      employees = <Employees>[];
      json['data'].forEach((v) {
        employees!.add(Employees.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (employees != null) {
      data['data'] = employees!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Employees {
  int? id;
  String? fullName;
  String? email;
  String? phone;
  String? image;
  String? roleAtDepartment;
  String? registerOtp;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  bool? isVerified;

  Employees(
      {this.id,
        this.fullName,
        this.email,
        this.phone,
        this.image,
        this.roleAtDepartment,
        this.registerOtp,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.isVerified});

  Employees.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    email = json['email'];
    phone = json['phone'];
    image = json['image'];
    roleAtDepartment = json['roleAtDepartment'];
    registerOtp = json['registerOtp'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    isVerified = json['isVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['image'] = image;
    data['roleAtDepartment'] = roleAtDepartment;
    data['registerOtp'] = registerOtp;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['isVerified'] = isVerified;
    return data;
  }
}
