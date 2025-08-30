class Home {
  Characters? characters;
  Episodes? episodes;
  Episodes? locations;

  Home({this.characters, this.episodes, this.locations});

  Home.fromJson(Map<String, dynamic> json) {
    characters =
        json['characters'] != null
            ? new Characters.fromJson(json['characters'])
            : null;
    episodes =
        json['episodes'] != null
            ? new Episodes.fromJson(json['episodes'])
            : null;
    locations =
        json['locations'] != null
            ? new Episodes.fromJson(json['locations'])
            : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.characters != null) {
      data['characters'] = this.characters!.toJson();
    }
    if (this.episodes != null) {
      data['episodes'] = this.episodes!.toJson();
    }
    if (this.locations != null) {
      data['locations'] = this.locations!.toJson();
    }
    return data;
  }
}

class Characters {
  Info? info;
  List<Results>? results;

  Characters({this.info, this.results});

  Characters.fromJson(Map<String, dynamic> json) {
    info = json['info'] != null ? new Info.fromJson(json['info']) : null;
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(new Results.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.info != null) {
      data['info'] = this.info!.toJson();
    }
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Info {
  int? count;

  Info({this.count});

  Info.fromJson(Map<String, dynamic> json) {
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    return data;
  }
}

class Results {
  int? id;
  String? name;
  String? image;
  String? gender;
  String? status;
  Location? location;

  Results({this.id, this.name, this.image, this.status, this.location});

  Results.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    status = json['status'];
    gender = json['gender'];
    location =
        json['location'] != null
            ? new Location.fromJson(json['location'])
            : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['image'] = this.image;
    data['status'] = this.status;
    data['gender'] = this.gender;
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    return data;
  }
}

class Location {
  String? name;

  Location({this.name});

  Location.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    return data;
  }
}

class Episodes {
  List<EPResults>? results;

  Episodes({this.results});

  Episodes.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      results = <EPResults>[];
      json['results'].forEach((v) {
        results!.add(new EPResults.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EPResults {
  String? id;
  String? name;

  EPResults({this.id, this.name});

  EPResults.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    return data;
  }
}
