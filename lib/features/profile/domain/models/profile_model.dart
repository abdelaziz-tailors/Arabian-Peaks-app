class ProfileModel {
  int? status;
  String? message;
  Data? data;

  ProfileModel({this.status, this.message, this.data});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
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
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? roleAtDepartment;
  bool? isVerified;

  Data(
      {this.id,
        this.fullName,
        this.email,
        this.phone,
        this.image,
        this.registerOtp,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.roleAtDepartment,
        this.isVerified});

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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['image'] = this.image;
    data['registerOtp'] = this.registerOtp;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['roleAtDepartment'] = this.roleAtDepartment;
    data['isVerified'] = this.isVerified;
    return data;
  }
}
