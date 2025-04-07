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
        employees!.add(new Employees.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.employees != null) {
      data['data'] = this.employees!.map((v) => v.toJson()).toList();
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
  int? isActive;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['image'] = this.image;
    data['roleAtDepartment'] = this.roleAtDepartment;
    data['registerOtp'] = this.registerOtp;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['isVerified'] = this.isVerified;
    return data;
  }
}
