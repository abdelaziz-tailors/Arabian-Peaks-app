class WishlistModel {
  int? status;
  String? message;
  List<Data>? data;

  WishlistModel({this.status, this.message, this.data});

  WishlistModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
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

  Data({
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

  Data.fromJson(Map<String, dynamic> json) {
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

class Locations {
  int? id;
  String? title;
  String? arabicTitle;
  String? parentId;
  String? isActive;

  Locations({
    this.id,
    this.title,
    this.arabicTitle,
    this.parentId,
    this.isActive,
  });

  Locations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    arabicTitle = json['arabicTitle'];
    parentId = json['parentId'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['arabicTitle'] = arabicTitle;
    data['parentId'] = parentId;
    data['isActive'] = isActive;
    return data;
  }
}
