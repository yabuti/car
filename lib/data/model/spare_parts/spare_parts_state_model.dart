import 'spare_part_model.dart';

class SparePartsStateModel {
  final List<SparePartModel> spareParts;
  final List<SparePartCategory> categories;
  final List<String> conditions;
  final int currentPage;
  final int lastPage;
  final int total;

  SparePartsStateModel({
    this.spareParts = const [],
    this.categories = const [],
    this.conditions = const [],
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
  });

  factory SparePartsStateModel.fromJson(Map<String, dynamic> json) {
    return SparePartsStateModel(
      spareParts: json['data'] != null
          ? (json['data'] as List)
              .map((item) => SparePartModel.fromJson(item))
              .toList()
          : [],
      categories: json['categories'] != null
          ? (json['categories'] as List)
              .map((item) => SparePartCategory.fromJson(item))
              .toList()
          : [],
      conditions: json['conditions'] != null
          ? List<String>.from(json['conditions'])
          : [],
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
    );
  }

  SparePartsStateModel copyWith({
    List<SparePartModel>? spareParts,
    List<SparePartCategory>? categories,
    List<String>? conditions,
    int? currentPage,
    int? lastPage,
    int? total,
  }) {
    return SparePartsStateModel(
      spareParts: spareParts ?? this.spareParts,
      categories: categories ?? this.categories,
      conditions: conditions ?? this.conditions,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      total: total ?? this.total,
    );
  }
}
