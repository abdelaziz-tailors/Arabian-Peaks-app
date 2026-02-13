class ProfileModel {
  int? status;
  String? message;
  Data? data;

  ProfileModel({this.status, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? fullName;
  String? email;
  String? phone;
  String? image;
  String? registerOtp;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  String? roleAtDepartment;
  bool? isVerified;
  List<String>? fcmToken;
  Department? department;

  Data({
    this.id,
    this.fullName,
    this.email,
    this.phone,
    this.image,
    this.registerOtp,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.roleAtDepartment,
    this.isVerified,
    this.fcmToken,
    this.department,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    email = json['email'];
    phone = json['phone'];
    image = json['image'];
    registerOtp = json['registerOtp'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    roleAtDepartment = json['roleAtDepartment'];
    isVerified = json['isVerified'];

    // Handle fcmToken (string or list)
    if (json['fcmToken'] != null) {
      try {
        fcmToken = List<String>.from(json['fcmToken']);
      } catch (e) {
        fcmToken = [];
      }
    }

    department =
    json['department'] != null ? Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['image'] = image;
    data['registerOtp'] = registerOtp;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['roleAtDepartment'] = roleAtDepartment;
    data['isVerified'] = isVerified;
    if (fcmToken != null) {
      data['fcmToken'] = fcmToken;
    }
    if (department != null) {
      data['department'] = department!.toJson();
    }
    return data;
  }
}

class Department {
  int? id;
  String? name;
  String? description;
  String? isActive;
  String? createdAt;
  String? updatedAt;
  Company? company;
  int? employeesCount;

  Department({
    this.id,
    this.name,
    this.description,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.company,
    this.employeesCount,
  });

  Department.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    company = json['company'] != null ? Company.fromJson(json['company']) : null;
    employeesCount = json['employeesCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (company != null) {
      data['company'] = company!.toJson();
    }
    data['employeesCount'] = employeesCount;
    return data;
  }
}

class Company {
  int? id;
  String? name;
  String? description;
  String? logo;
  String? createdAt;
  String? updatedAt;
  Country? country;

  Company({
    this.id,
    this.name,
    this.description,
    this.logo,
    this.createdAt,
    this.updatedAt,
    this.country,
  });

  Company.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    logo = json['logo'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    country =
    json['country'] != null ? Country.fromJson(json['country']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['logo'] = logo;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (country != null) {
      data['country'] = country!.toJson();
    }
    return data;
  }
}

class Country {
  int? id;
  String? title;

  Country({this.id, this.title});

  Country.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    return data;
  }
}
