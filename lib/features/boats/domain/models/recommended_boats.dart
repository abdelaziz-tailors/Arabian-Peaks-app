
import 'location_model.dart';

class RecommendedBoatsModel {
  int? status;
  String? message;
  List<RecommendedBoats>? data;

  RecommendedBoatsModel({this.status, this.message, this.data});

  RecommendedBoatsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <RecommendedBoats>[];
      json['data'].forEach((v) {
        data!.add(new RecommendedBoats.fromJson(v));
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

class RecommendedBoats {
  int? id;
  String? name;
  String? arabicName;
  String? description;
  String? arabicDescription;
  String? model;
  String? passengersCapacity;
  String? portId;
  bool? isActive;
  String? recommended;
  String? bestBoat;
  String? boatShape;
  List<String>? photos;
  dynamic rating;
  bool? isFavourite;
  Port? port;
  List<Locations>? locations;

  RecommendedBoats(
      {this.id,
        this.name,
        this.arabicName,
        this.description,
        this.arabicDescription,
        this.model,
        this.passengersCapacity,
        this.portId,
        this.isActive,
        this.recommended,
        this.bestBoat,
        this.boatShape,
        this.photos,
        this.rating,
        this.isFavourite,
        this.port,
        this.locations});

  RecommendedBoats.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    arabicName = json['arabicName'];
    description = json['description'];
    arabicDescription = json['arabicDescription'];
    model = json['model'];
    passengersCapacity = json['passengersCapacity'];
    portId = json['portId'];
    isActive = json['isActive'];
    recommended = json['recommended'];
    bestBoat = json['bestBoat'];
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
    data['portId'] = this.portId;
    data['isActive'] = this.isActive;
    data['recommended'] = this.recommended;
    data['bestBoat'] = this.bestBoat;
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
  String? cityId;
  String? isActive;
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

