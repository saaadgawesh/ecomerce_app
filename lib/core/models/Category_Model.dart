class categorymodel {
  String id;
  String name;
  String slug;
  String image;

  categorymodel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
  });

  factory categorymodel.fromJson(Map<String, dynamic> json) => categorymodel(
    id: json['_id'] as String,
    name: json['name'] as String,
    slug: json['slug'] as String,
    image: json['image'] as String,
  );

  Map<String, dynamic> toJson() => {
    '_id': id,
    'name': name,
    'slug': slug,
    'image': image,
  };
}
