import '../../../boats/domain/models/location_model.dart';

class BookingReservationModel {
  int? status;
  String? message;
  List<BookingReservation>? data;

  BookingReservationModel({this.status, this.message, this.data});

  BookingReservationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BookingReservation>[];
      json['data'].forEach((v) {
        data!.add(BookingReservation.fromJson(v));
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

class BookingReservation {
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
  double? totalHours;
  Locations? locations;
  Boat? boat;

  BookingReservation({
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
    this.locations,
    this.boat,
  });

  BookingReservation.fromJson(Map<String, dynamic> json) {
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
    totalHours = double.parse(json['totalHours'].toString());
    locations =
        json['location'] != null
            ? new Locations.fromJson(json['location'])
            : null;
    boat = json['boat'] != null ? new Boat.fromJson(json['boat']) : null;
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
    if (locations != null) {
      data['location'] = locations!.toJson();
    }
    if (boat != null) {
      data['boat'] = boat!.toJson();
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
