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
        data!.add(new Data.fromJson(v));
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

  Data(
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

class Locations {
  int? id;
  String? title;
  String? arabicTitle;
  String? parentId;
  String? isActive;

  Locations(
      {this.id, this.title, this.arabicTitle, this.parentId, this.isActive});

  Locations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    arabicTitle = json['arabicTitle'];
    parentId = json['parentId'];
    isActive = json['isActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['arabicTitle'] = this.arabicTitle;
    data['parentId'] = this.parentId;
    data['isActive'] = this.isActive;
    return data;
  }
}
