import '../../../boats/domain/models/location_model.dart';

class GetBoatDetailsModel {
  int? status;
  String? message;
  GetBoatDetails? data;

  GetBoatDetailsModel({this.status, this.message, this.data});

  GetBoatDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? GetBoatDetails.fromJson(json['data']) : null;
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

class GetBoatDetails {
  int? id;
  String? name;
  String? description;
  String? model;
  String? passengersCapacity;
  List<Locations>? locations;
  String? boatShape;
  List<String>? photos;
  dynamic rating;
  bool? isFavourite;
  List<Reviews>? reviews;
  Port? port;

  GetBoatDetails({
    this.id,
    this.name,
    this.description,
    this.model,
    this.passengersCapacity,
    this.locations,
    this.boatShape,
    this.photos,
    this.rating,
    this.isFavourite,
    this.port,
    this.reviews,
  });

  GetBoatDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    model = json['model'];
    passengersCapacity = json['passengersCapacity'];
    if (json['locations'] != null) {
      locations = <Locations>[];
      json['locations'].forEach((v) {
        locations!.add(new Locations.fromJson(v));
      });
    }
    port = json['port'] != null ? new Port.fromJson(json['port']) : null;
    boatShape = json['boatShape'];
    photos = json['photos']?.cast<String>();
    rating = (json['rating'] is int || json['rating'] is double) ? json['rating'].toDouble() : null;
    isFavourite = json['isFavourite'];
    reviews = json['reviews'] != null ? (json['reviews'] as List).map((v) => Reviews.fromJson(v)).toList() : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['model'] = model;
    data['passengersCapacity'] = passengersCapacity;
    if (this.port != null) {
      data['port'] = this.port!.toJson();
    }
    if (this.locations != null) {
      data['locations'] = this.locations!.map((v) => v.toJson()).toList();
    }
    data['boatShape'] = boatShape;
    data['photos'] = photos;
    data['rating'] = rating;
    data['isFavourite'] = isFavourite;
    if (reviews != null) {
      data['reviews'] = reviews!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Reviews {
  int? id;
  String? review;
  int? rating;
  String? createdAt;
  Reviewer? reviewer;

  Reviews({this.id, this.review, this.rating, this.createdAt, this.reviewer});

  Reviews.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    review = json['review'];
    rating = json['rating'];
    createdAt = json['createdAt'];
    reviewer = json['reviewer'] != null ? Reviewer.fromJson(json['reviewer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['review'] = review;
    data['rating'] = rating;
    data['createdAt'] = createdAt;
    if (reviewer != null) {
      data['reviewer'] = reviewer!.toJson();
    }
    return data;
  }
}

class Reviewer {
  int? id;
  String? fullName;
  String? image;
  bool? isVerified;

  Reviewer({this.id, this.fullName, this.image, this.isVerified});

  Reviewer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['fullName'];
    image = json['image'];
    isVerified = json['isVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['fullName'] = fullName;
    data['image'] = image;
    data['isVerified'] = isVerified;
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
