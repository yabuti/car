import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/model/pre_order/pre_order_request_model.dart';
import '../../../logic/repository/pre_order_repository.dart';
import 'pre_order_state.dart';

class PreOrderCubit extends Cubit<PreOrderState> {
  final PreOrderRepository _repository;

  PreOrderCubit(this._repository) : super(const PreOrderInitial());

  // Available filter options
  final List<String> availableModels = [
    'Sedan',
    'SUV',
    'Truck',
    'Coupe',
    'Hatchback',
    'Convertible',
    'Van',
    'Wagon',
  ];

  final List<String> availableConditions = [
    'New',
    'Excellent',
    'Good',
    'Fair',
  ];

  final List<int> availableYears = List.generate(
    30,
    (index) => DateTime.now().year - index,
  );

  Future<void> loadCars() async {
    emit(PreOrderLoading(
      cars: state.cars,
      searchQuery: state.searchQuery,
      selectedModel: state.selectedModel,
      selectedCondition: state.selectedCondition,
      selectedYear: state.selectedYear,
      minMileage: state.minMileage,
      maxMileage: state.maxMileage,
    ));

    try {
      final cars = await _repository.getPreOrderCars(
        page: 1,
        searchQuery: state.searchQuery,
        model: state.selectedModel,
        condition: state.selectedCondition,
        year: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      );

      emit(PreOrderLoaded(
        cars: cars,
        currentPage: 1,
        hasMore: cars.length >= 20,
        searchQuery: state.searchQuery,
        selectedModel: state.selectedModel,
        selectedCondition: state.selectedCondition,
        selectedYear: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      ));
    } catch (e) {
      emit(PreOrderError(
        message: e.toString(),
        cars: state.cars,
        searchQuery: state.searchQuery,
        selectedModel: state.selectedModel,
        selectedCondition: state.selectedCondition,
        selectedYear: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      ));
    }
  }

  Future<void> loadMoreCars() async {
    if (state.isLoading || !state.hasMore) return;

    try {
      final nextPage = state.currentPage + 1;
      final newCars = await _repository.getPreOrderCars(
        page: nextPage,
        searchQuery: state.searchQuery,
        model: state.selectedModel,
        condition: state.selectedCondition,
        year: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      );

      emit(PreOrderLoaded(
        cars: [...state.cars, ...newCars],
        currentPage: nextPage,
        hasMore: newCars.length >= 20,
        searchQuery: state.searchQuery,
        selectedModel: state.selectedModel,
        selectedCondition: state.selectedCondition,
        selectedYear: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      ));
    } catch (e) {
      // Keep current state on pagination error
    }
  }

  void applyFilters({
    String? searchQuery,
    String? model,
    String? condition,
    int? year,
    double? minMileage,
    double? maxMileage,
  }) {
    emit(PreOrderLoaded(
      cars: state.cars,
      currentPage: state.currentPage,
      hasMore: state.hasMore,
      searchQuery: searchQuery,
      selectedModel: model,
      selectedCondition: condition,
      selectedYear: year,
      minMileage: minMileage,
      maxMileage: maxMileage,
    ));
    loadCars();
  }

  void resetFilters() {
    emit(const PreOrderLoaded(
      cars: [],
      currentPage: 1,
      hasMore: true,
    ));
    loadCars();
  }

  Future<void> submitPreOrder(PreOrderRequestModel request) async {
    emit(PreOrderSubmitting(
      cars: state.cars,
      currentPage: state.currentPage,
      searchQuery: state.searchQuery,
      selectedModel: state.selectedModel,
      selectedCondition: state.selectedCondition,
      selectedYear: state.selectedYear,
      minMileage: state.minMileage,
      maxMileage: state.maxMileage,
    ));

    try {
      await _repository.submitPreOrder(request);
      emit(const PreOrderSubmitted(
        message: 'Pre-order request submitted successfully!',
      ));
    } catch (e) {
      emit(PreOrderError(
        message: 'Failed to submit pre-order: ${e.toString()}',
        cars: state.cars,
        currentPage: state.currentPage,
        searchQuery: state.searchQuery,
        selectedModel: state.selectedModel,
        selectedCondition: state.selectedCondition,
        selectedYear: state.selectedYear,
        minMileage: state.minMileage,
        maxMileage: state.maxMileage,
      ));
    }
  }

  void resetState() {
    emit(PreOrderLoaded(
      cars: state.cars,
      currentPage: state.currentPage,
      hasMore: state.hasMore,
      searchQuery: state.searchQuery,
      selectedModel: state.selectedModel,
      selectedCondition: state.selectedCondition,
      selectedYear: state.selectedYear,
      minMileage: state.minMileage,
      maxMileage: state.maxMileage,
    ));
  }
}
