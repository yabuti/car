import '../../../data/model/spare_parts/spare_part_model.dart';

abstract class SparePartsState {}

class SparePartsInitial extends SparePartsState {}

class SparePartsLoading extends SparePartsState {}

class SparePartsLoadingMore extends SparePartsState {}

class SparePartsCategoriesLoaded extends SparePartsState {
  final List<SparePartCategory> categories;
  final List<String> conditions;

  SparePartsCategoriesLoaded({
    required this.categories,
    required this.conditions,
  });
}

class SparePartsLoaded extends SparePartsState {
  final List<SparePartModel> spareParts;
  final int currentPage;
  final int lastPage;
  final int total;

  SparePartsLoaded({
    required this.spareParts,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });
}

class SparePartDetailsLoaded extends SparePartsState {
  final SparePartModel sparePart;

  SparePartDetailsLoaded({required this.sparePart});
}

class SparePartsError extends SparePartsState {
  final String message;

  SparePartsError({required this.message});
}
