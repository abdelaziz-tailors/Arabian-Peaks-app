
import '../../../boats/domain/models/location_model.dart';

class BookingReservationDetailsModel {
  int? status;
  String? message;
  BookingReservationDetails? data;

  BookingReservationDetailsModel({this.status, this.message, this.data});

  BookingReservationDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new BookingReservationDetails.fromJson(json['data']) : null;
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

class BookingReservationDetails {
  int? id;
  String? code;
  int? creatorId;
  int? boatId;
  String? startTime;
  String? endTime;
  int? passengersCount;
  int? locationId;
  String? status;
  String? cancelReason;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? acceptedPassengersCount;
  int? pendingPassengersCount;
  int? rejectedPassengersCount;
  num? totalHours;  // Changed from double? to num?
  Locations? location;
  Boat? boat;
  List<Passengers>? passengers;

  BookingReservationDetails(
      {this.id,
        this.code,
        this.creatorId,
        this.boatId,
        this.startTime,
        this.endTime,
        this.passengersCount,
        this.locationId,
        this.status,
        this.cancelReason,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.acceptedPassengersCount,
        this.pendingPassengersCount,
        this.rejectedPassengersCount,
        this.totalHours,
        this.location,
        this.boat,
        this.passengers});

  BookingReservationDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    code = json['code'];
    creatorId = json['creatorId'];
    boatId = json['boatId'];
    startTime = json['startTime'];
    endTime = json['endTime'];
    passengersCount = json['passengersCount'];
    locationId = json['locationId'];
    status = json['status'];
    cancelReason = json['cancelReason'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    acceptedPassengersCount = json['acceptedPassengersCount'];
    pendingPassengersCount = json['pendingPassengersCount'];
    rejectedPassengersCount = json['rejectedPassengersCount'];

    // Handling the totalHours field that could be an int or a double
    totalHours = json['totalHours'] is int
        ? (json['totalHours'] as int).toDouble()
        : json['totalHours'];

    location = json['location'] != null
        ? new Locations.fromJson(json['location'])
        : null;
    boat = json['boat'] != null ? new Boat.fromJson(json['boat']) : null;
    if (json['passengers'] != null) {
      passengers = <Passengers>[];
      json['passengers'].forEach((v) {
        passengers!.add(new Passengers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['code'] = this.code;
    data['creatorId'] = this.creatorId;
    data['boatId'] = this.boatId;
    data['startTime'] = this.startTime;
    data['endTime'] = this.endTime;
    data['passengersCount'] = this.passengersCount;
    data['locationId'] = this.locationId;
    data['status'] = this.status;
    data['cancelReason'] = this.cancelReason;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['acceptedPassengersCount'] = this.acceptedPassengersCount;
    data['pendingPassengersCount'] = this.pendingPassengersCount;
    data['rejectedPassengersCount'] = this.rejectedPassengersCount;
    data['totalHours'] = this.totalHours;
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    if (this.boat != null) {
      data['boat'] = this.boat!.toJson();
    }
    if (this.passengers != null) {
      data['passengers'] = this.passengers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Boat {
  int? id;
  String? name;
  String? arabicName;
  String? description;
  String? arabicDescription;
  String? model;
  int? passengersCapacity;
  bool? isActive;
  int? recommended;
  int? bestBoat;
  int? portId;
  String? boatShape;
  List<String>? photos;
  dynamic rating;
  bool? isFavourite;
  Port? port;
  List<Locations>? locations;

  Boat(
      {this.id,
        this.name,
        this.arabicName,
        this.description,
        this.arabicDescription,
        this.model,
        this.passengersCapacity,
        this.isActive,
        this.recommended,
        this.bestBoat,
        this.portId,
        this.boatShape,
        this.photos,
        this.rating,
        this.isFavourite,
        this.port,
        this.locations});

  Boat.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    arabicName = json['arabicName'];
    description = json['description'];
    arabicDescription = json['arabicDescription'];
    model = json['model'];
    passengersCapacity = json['passengersCapacity'];
    isActive = json['isActive'];
    recommended = json['recommended'];
    bestBoat = json['bestBoat'];
    portId = json['portId'];
    boatShape = json['boatShape'];
    photos = json['photos'].cast<String>();
    rating = json['rating'];
    isFavourite = json['isFavourite'];
    port = json['port'] != null ? new Port.fromJson(json['port']) : null;
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(new Locations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['arabicName'] = this.arabicName;
    data['description'] = this.description;
    data['arabicDescription'] = this.arabicDescription;
    data['model'] = this.model;
    data['passengersCapacity'] = this.passengersCapacity;
    data['isActive'] = this.isActive;
    data['recommended'] = this.recommended;
    data['bestBoat'] = this.bestBoat;
    data['portId'] = this.portId;
    data['boatShape'] = this.boatShape;
    data['photos'] = this.photos;
    data['rating'] = this.rating;
    data['isFavourite'] = this.isFavourite;
    if (this.port != null) {
      data['port'] = this.port!.toJson();
    }
    if (this.locations != null) {
      data['locations'] = this.locations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Port {
  int? id;
  String? name;
  String? arabicName;
  int? cityId;
  int? isActive;
  String? createdAt;
  String? updatedAt;

  Port(
      {this.id,
        this.name,
        this.arabicName,
        this.cityId,
        this.isActive,
        this.createdAt,
        this.updatedAt});

  Port.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    arabicName = json['arabicName'];
    cityId = json['cityId'];
    isActive = json['isActive'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['arabicName'] = this.arabicName;
    data['cityId'] = this.cityId;
    data['isActive'] = this.isActive;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Passengers {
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

  Passengers(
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

  Passengers.fromJson(Map<String, dynamic> json) {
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
