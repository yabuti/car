import 'pre_order_car_model.dart';

class PreOrderStateModel {
  final List<PreOrderCarModel> cars;
  final bool isLoading;
  final String? error;
  final int currentPage;
  final bool hasMore;

  // Filter parameters
  final String? searchQuery;
  final String? selectedModel;
  final String? selectedCondition;
  final int? selectedYear;
  final double? minMileage;
  final double? maxMileage;

  PreOrderStateModel({
    this.cars = const [],
    this.isLoading = false,
    this.error,
    this.currentPage = 1,
    this.hasMore = true,
    this.searchQuery,
    this.selectedModel,
    this.selectedCondition,
    this.selectedYear,
    this.minMileage,
    this.maxMileage,
  });

  PreOrderStateModel copyWith({
    List<PreOrderCarModel>? cars,
    bool? isLoading,
    String? error,
    int? currentPage,
    bool? hasMore,
    String? searchQuery,
    String? selectedModel,
    String? selectedCondition,
    int? selectedYear,
    double? minMileage,
    double? maxMileage,
  }) {
    return PreOrderStateModel(
      cars: cars ?? this.cars,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedModel: selectedModel ?? this.selectedModel,
      selectedCondition: selectedCondition ?? this.selectedCondition,
      selectedYear: selectedYear ?? this.selectedYear,
      minMileage: minMileage ?? this.minMileage,
      maxMileage: maxMileage ?? this.maxMileage,
    );
  }

  bool get hasActiveFilters =>
      searchQuery != null ||
      selectedModel != null ||
      selectedCondition != null ||
      selectedYear != null ||
      minMileage != null ||
      maxMileage != null;
}
