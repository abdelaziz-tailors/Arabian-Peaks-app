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
        data!.add(Passenger.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Passenger {
  int? id;
  String? reservationId;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['reservationId'] = reservationId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['nationalId'] = nationalId;
    data['nationalIdExpireDate'] = nationalIdExpireDate;
    data['idCardFront'] = idCardFront;
    data['idCardBack'] = idCardBack;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    return data;
  }
}
