
class AddressModel {
  PlusCode? plusCode;
  List<Results>? results;
  String? status;

  AddressModel({this.plusCode, this.results, this.status});

  AddressModel.fromJson(Map<String, dynamic> json) {
    plusCode = json["plus_code"] == null ? null : PlusCode.fromJson(json["plus_code"]);
    results = json["results"] == null ? null : (json["results"] as List).map((e) => Results.fromJson(e)).toList();
    status = json["status"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(plusCode != null) {
      _data["plus_code"] = plusCode?.toJson();
    }
    if(results != null) {
      _data["results"] = results?.map((e) => e.toJson()).toList();
    }
    _data["status"] = status;
    return _data;
  }
}

class Results {
  List<AddressComponents>? addressComponents;
  String? formattedAddress;
  Geometry? geometry;
  List<NavigationPoints>? navigationPoints;
  String? placeId;
  PlusCode1? plusCode;
  List<String>? types;

  Results({this.addressComponents, this.formattedAddress, this.geometry, this.navigationPoints, this.placeId, this.plusCode, this.types});

  Results.fromJson(Map<String, dynamic> json) {
    addressComponents = json["address_components"] == null ? null : (json["address_components"] as List).map((e) => AddressComponents.fromJson(e)).toList();
    formattedAddress = json["formatted_address"];
    geometry = json["geometry"] == null ? null : Geometry.fromJson(json["geometry"]);
    navigationPoints = json["navigation_points"] == null ? null : (json["navigation_points"] as List).map((e) => NavigationPoints.fromJson(e)).toList();
    placeId = json["place_id"];
    plusCode = json["plus_code"] == null ? null : PlusCode1.fromJson(json["plus_code"]);
    types = json["types"] == null ? null : List<String>.from(json["types"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(addressComponents != null) {
      _data["address_components"] = addressComponents?.map((e) => e.toJson()).toList();
    }
    _data["formatted_address"] = formattedAddress;
    if(geometry != null) {
      _data["geometry"] = geometry?.toJson();
    }
    if(navigationPoints != null) {
      _data["navigation_points"] = navigationPoints?.map((e) => e.toJson()).toList();
    }
    _data["place_id"] = placeId;
    if(plusCode != null) {
      _data["plus_code"] = plusCode?.toJson();
    }
    if(types != null) {
      _data["types"] = types;
    }
    return _data;
  }
}

class PlusCode1 {
  String? compoundCode;
  String? globalCode;

  PlusCode1({this.compoundCode, this.globalCode});

  PlusCode1.fromJson(Map<String, dynamic> json) {
    compoundCode = json["compound_code"];
    globalCode = json["global_code"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["compound_code"] = compoundCode;
    _data["global_code"] = globalCode;
    return _data;
  }
}

class NavigationPoints {
  Location1? location;

  NavigationPoints({this.location});

  NavigationPoints.fromJson(Map<String, dynamic> json) {
    location = json["location"] == null ? null : Location1.fromJson(json["location"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(location != null) {
      _data["location"] = location?.toJson();
    }
    return _data;
  }
}

class Location1 {
  dynamic latitude;
  dynamic longitude;

  Location1({this.latitude, this.longitude});

  Location1.fromJson(Map<String, dynamic> json) {
    latitude = json["latitude"];
    longitude = json["longitude"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["latitude"] = latitude;
    _data["longitude"] = longitude;
    return _data;
  }
}

class Geometry {
  Location? location;
  String? locationType;
  Viewport? viewport;

  Geometry({this.location, this.locationType, this.viewport});

  Geometry.fromJson(Map<String, dynamic> json) {
    location = json["location"] == null ? null : Location.fromJson(json["location"]);
    locationType = json["location_type"];
    viewport = json["viewport"] == null ? null : Viewport.fromJson(json["viewport"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(location != null) {
      _data["location"] = location?.toJson();
    }
    _data["location_type"] = locationType;
    if(viewport != null) {
      _data["viewport"] = viewport?.toJson();
    }
    return _data;
  }
}

class Viewport {
  Northeast? northeast;
  Southwest? southwest;

  Viewport({this.northeast, this.southwest});

  Viewport.fromJson(Map<String, dynamic> json) {
    northeast = json["northeast"] == null ? null : Northeast.fromJson(json["northeast"]);
    southwest = json["southwest"] == null ? null : Southwest.fromJson(json["southwest"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    if(northeast != null) {
      _data["northeast"] = northeast?.toJson();
    }
    if(southwest != null) {
      _data["southwest"] = southwest?.toJson();
    }
    return _data;
  }
}

class Southwest {
  dynamic lat;
  dynamic lng;

  Southwest({this.lat, this.lng});

  Southwest.fromJson(Map<String, dynamic> json) {
    lat = json["lat"];
    lng = json["lng"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["lat"] = lat;
    _data["lng"] = lng;
    return _data;
  }
}

class Northeast {
  dynamic lat;
  dynamic lng;

  Northeast({this.lat, this.lng});

  Northeast.fromJson(Map<String, dynamic> json) {
    lat = json["lat"];
    lng = json["lng"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["lat"] = lat;
    _data["lng"] = lng;
    return _data;
  }
}

class Location {
  dynamic lat;
  dynamic lng;

  Location({this.lat, this.lng});

  Location.fromJson(Map<String, dynamic> json) {
    lat = json["lat"];
    lng = json["lng"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["lat"] = lat;
    _data["lng"] = lng;
    return _data;
  }
}

class AddressComponents {
  String? longName;
  String? shortName;
  List<String>? types;

  AddressComponents({this.longName, this.shortName, this.types});

  AddressComponents.fromJson(Map<String, dynamic> json) {
    longName = json["long_name"];
    shortName = json["short_name"];
    types = json["types"] == null ? null : List<String>.from(json["types"]);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["long_name"] = longName;
    _data["short_name"] = shortName;
    if(types != null) {
      _data["types"] = types;
    }
    return _data;
  }
}

class PlusCode {
  String? compoundCode;
  String? globalCode;

  PlusCode({this.compoundCode, this.globalCode});

  PlusCode.fromJson(Map<String, dynamic> json) {
    compoundCode = json["compound_code"];
    globalCode = json["global_code"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["compound_code"] = compoundCode;
    _data["global_code"] = globalCode;
    return _data;
  }
}