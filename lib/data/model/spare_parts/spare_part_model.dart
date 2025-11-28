class SparePartModel {
  final int id;
  final String name;
  final String? slug;
  final String? description;
  final double price;
  final String? condition;
  final String? image;
  final String? compatibleModels;
  final SparePartCategory? category;
  final String? sellerName;
  final String? sellerContact;
  final bool isAvailable;
  final DateTime? createdAt;

  SparePartModel({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    required this.price,
    this.condition,
    this.image,
    this.compatibleModels,
    this.category,
    this.sellerName,
    this.sellerContact,
    this.isAvailable = true,
    this.createdAt,
  });

  factory SparePartModel.fromJson(Map<String, dynamic> json) {
    return SparePartModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'],
      description: json['description'],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      condition: json['condition'],
      image: json['image'],
      compatibleModels: json['compatible_models'],
      category: json['category'] != null
          ? SparePartCategory.fromJson(json['category'])
          : null,
      sellerName: json['seller_name'],
      sellerContact: json['seller_contact'],
      isAvailable: json['is_available'] ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'price': price,
      'condition': condition,
      'image': image,
      'compatible_models': compatibleModels,
      'category': category?.toJson(),
      'seller_name': sellerName,
      'seller_contact': sellerContact,
      'is_available': isAvailable,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}

class SparePartCategory {
  final int id;
  final String name;
  final String? slug;

  SparePartCategory({
    required this.id,
    required this.name,
    this.slug,
  });

  factory SparePartCategory.fromJson(Map<String, dynamic> json) {
    return SparePartCategory(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      slug: json['slug'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
    };
  }
}
