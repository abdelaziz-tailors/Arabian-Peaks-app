
import 'location_model.dart';

class BestBoatsModel {
  int? status;
  String? message;
  List<BestBoats>? data;

  BestBoatsModel({this.status, this.message, this.data});

  BestBoatsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <BestBoats>[];
      json['data'].forEach((v) {
        data!.add(BestBoats.fromJson(v));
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

class BestBoats {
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

  BestBoats(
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

  BestBoats.fromJson(Map<String, dynamic> json) {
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
    data['portId'] = portId;
    data['isActive'] = isActive;
    data['recommended'] = recommended;
    data['bestBoat'] = bestBoat;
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

