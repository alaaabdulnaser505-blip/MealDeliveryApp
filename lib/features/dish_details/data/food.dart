class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;


  const Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,

  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'description': description,
    'price': price,
    'image': image,
  };

  factory Food.fromMap(Map<dynamic, dynamic> map) => Food(
    id: map['id'] as String,
    name: map['name'] as String,
    description: map['description'] as String? ?? '',
    price: (map['price'] as num).toDouble(),
    image: map['image'] as String? ?? '',
  );
}
