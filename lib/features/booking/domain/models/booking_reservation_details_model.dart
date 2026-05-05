import '../../../boats/domain/models/location_model.dart';

class BookingReservationDetailsModel {
  int? status;
  String? message;
  BookingReservationDetails? data;

  BookingReservationDetailsModel({this.status, this.message, this.data});

  BookingReservationDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data =
        json['data'] != null
            ? BookingReservationDetails.fromJson(json['data'])
            : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class BookingReservationDetails {
  int? id;
  String? code;
  String? creatorId;
  String? boatId;
  String? startTime;
  String? endTime;
  String? passengersCount;
  String? locationId;
  String? status;
  String? cancelReason;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  String? acceptedPassengersCount;
  String? pendingPassengersCount;
  String? rejectedPassengersCount;
  num? totalHours;
  Locations? location;
  Boat? boat;
  List<Passengers>? passengers;

  // ✅ NEW
  Creator? creator;
  Port? port;

  BookingReservationDetails({
    this.id,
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
    this.passengers,
    this.creator, // ✅
    this.port, // ✅
  });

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

    totalHours =
        json['totalHours'] is int
            ? (json['totalHours'] as int).toDouble()
            : json['totalHours'];

    location =
        json['location'] != null ? Locations.fromJson(json['location']) : null;

    boat = json['boat'] != null ? Boat.fromJson(json['boat']) : null;

    // ✅ NEW
    creator =
        json['creator'] != null ? Creator.fromJson(json['creator']) : null;

    port = json['port'] != null ? Port.fromJson(json['port']) : null;

    if (json['passengers'] != null) {
      passengers = <Passengers>[];
      json['passengers'].forEach((v) {
        passengers!.add(Passengers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['code'] = code;
    data['creatorId'] = creatorId;
    data['boatId'] = boatId;
    data['startTime'] = startTime;
    data['endTime'] = endTime;
    data['passengersCount'] = passengersCount;
    data['locationId'] = locationId;
    data['status'] = status;
    data['cancelReason'] = cancelReason;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    data['acceptedPassengersCount'] = acceptedPassengersCount;
    data['pendingPassengersCount'] = pendingPassengersCount;
    data['rejectedPassengersCount'] = rejectedPassengersCount;
    data['totalHours'] = totalHours;

    if (location != null) data['location'] = location!.toJson();
    if (boat != null) data['boat'] = boat!.toJson();

    // ✅ NEW
    if (creator != null) data['creator'] = creator!.toJson();
    if (port != null) data['port'] = port!.toJson();

    if (passengers != null) {
      data['passengers'] = passengers!.map((v) => v.toJson()).toList();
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
  String? passengersCapacity;
  bool? isActive;
  String? recommended;
  String? bestBoat;
  String? portId;
  String? boatShape;
  List<String>? photos;
  dynamic rating;
  bool? isFavourite;
  Port? port;
  List<Locations>? locations;

  Boat({
    this.id,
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
    this.locations,
  });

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
    photos = json['photos'] != null ? List<String>.from(json['photos']) : [];
    rating = json['rating'];
    isFavourite = json['isFavourite'];
    port = json['port'] != null ? Port.fromJson(json['port']) : null;
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(Locations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['arabicName'] = arabicName;
    data['description'] = description;
    data['arabicDescription'] = arabicDescription;
    data['model'] = model;
    data['passengersCapacity'] = passengersCapacity;
    data['isActive'] = isActive;
    data['recommended'] = recommended;
    data['bestBoat'] = bestBoat;
    data['portId'] = portId;
    data['boatShape'] = boatShape;
    data['photos'] = photos;
    data['rating'] = rating;
    data['isFavourite'] = isFavourite;
    if (port != null) {
      data['port'] = port!.toJson();
    }
    if (locations != null) {
      data['locations'] = locations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Port {
  int? id;
  String? name;
  String? arabicName;
  String? cityId;
  String? isActive;
  String? createdAt;
  String? updatedAt;

  Port({
    this.id,
    this.name,
    this.arabicName,
    this.cityId,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['arabicName'] = arabicName;
    data['cityId'] = cityId;
    data['isActive'] = isActive;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class Passengers {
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

  Passengers({
    this.id,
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
    this.deletedAt,
  });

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

class Creator {
  int? id;
  String? fullName;
  String? email;
  String? phone;
  String? image;

  Creator({this.id, this.fullName, this.email, this.phone, this.image});

  Creator.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    email = json['email'];
    phone = json['phone'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['image'] = image;
    return data;
  }
}
