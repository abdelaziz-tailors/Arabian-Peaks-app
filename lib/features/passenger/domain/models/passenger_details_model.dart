class PassengerDetailsModel {
  int? status;
  String? message;
  List<Passenger>? data;

  PassengerDetailsModel({this.status, this.message, this.data});

  PassengerDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Passenger>[];
      json['data'].forEach((v) {
        data!.add(new Passenger.fromJson(v));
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

class Passenger {
  int? id;
  int? reservationId;
  String? fullName;
  String? email;
  String? phone;
  String? nationalId;
  String? nationalIdExpireDate;
  String? idCardFront;
  String? idCardBack;
  String? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Passenger(
      {this.id,
        this.reservationId,
        this.fullName,
        this.email,
        this.phone,
        this.nationalId,
        this.nationalIdExpireDate,
        this.idCardFront,
        this.idCardBack,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  Passenger.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reservationId = json['reservationId'];
    fullName = json['fullName'];
    email = json['email'];
    phone = json['phone'];
    nationalId = json['nationalId'];
    nationalIdExpireDate = json['nationalIdExpireDate'];
    idCardFront = json['idCardFront'];
    idCardBack = json['idCardBack'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['reservationId'] = this.reservationId;
    data['fullName'] = this.fullName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['nationalId'] = this.nationalId;
    data['nationalIdExpireDate'] = this.nationalIdExpireDate;
    data['idCardFront'] = this.idCardFront;
    data['idCardBack'] = this.idCardBack;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    return data;
  }
}
