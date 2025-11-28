class PreOrderCarModel {
  final int id;
  final String name;
  final String? model;
  final int? year;
  final double? mileage;
  final String? condition;
  final double price;
  final String? image;
  final bool isAvailable;

  PreOrderCarModel({
    required this.id,
    required this.name,
    this.model,
    this.year,
    this.mileage,
    this.condition,
    required this.price,
    this.image,
    this.isAvailable = true,
  });

  factory PreOrderCarModel.fromJson(Map<String, dynamic> json) {
    return PreOrderCarModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      model: json['model'],
      year: json['year'],
      mileage: json['mileage'] != null 
          ? double.tryParse(json['mileage'].toString()) 
          : null,
      condition: json['condition'],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      image: json['image'],
      description: json['description'],
      isAvailable: json['is_available'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (mileage != null) 'mileage': mileage,
      if (condition != null) 'condition': condition,
      'price': price,
      if (image != null) 'image': image,
      if (description != null) 'description': description,
      'is_available': isAvailable,
    };
  }
}
