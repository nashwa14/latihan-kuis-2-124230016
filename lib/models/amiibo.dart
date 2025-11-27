class Amiibo {
  final String name;
  final String image;
  final String gameSeries;
  final String type;
  final String head;
  final String tail;
  final Map<String, dynamic>? release;  // <— diperbarui

  Amiibo({
    required this.name,
    required this.image,
    required this.gameSeries,
    required this.type,
    required this.head,
    required this.tail,
    required this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      name: json['name'],
      image: json['image'],
      gameSeries: json['gameSeries'],
      type: json['type'],
      head: json['head'],
      tail: json['tail'],
      release: json['release'], // full object
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'gameSeries': gameSeries,
      'type': type,
      'head': head,
      'tail': tail,
      'release': release,
    };
  }
}
