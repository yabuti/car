import 'package:flutter_bloc/flutter_bloc.dart';
import 'spare_parts_state.dart';
import '../../../data/model/spare_parts/spare_parts_state_model.dart';
import '../../../data/model/spare_parts/spare_part_model.dart';
import '../../repository/spare_parts_repository.dart';

class SparePartsCubit extends Cubit<SparePartsState> {
  final SparePartsRepository repository;

  SparePartsCubit({required this.repository}) : super(SparePartsInitial());

  // Filters
  String? _searchQuery;
  String? _selectedCategory;
  String? _selectedCondition;
  double? _minPrice;
  double? _maxPrice;
  int _currentPage = 1;

  Future<void> loadCategories() async {
    try {
      emit(SparePartsLoading());
      final response = await repository.getCategories();
      
      final categories = (response['categories'] as List?)
              ?.map((item) => SparePartCategory.fromJson(item))
              .toList() ??
          [];
      
      final conditions = (response['conditions'] as List?)
              ?.map((item) => item.toString())
              .toList() ??
          [];

      emit(SparePartsCategoriesLoaded(
        categories: categories,
        conditions: conditions,
      ));
    } catch (e) {
      emit(SparePartsError(message: e.toString()));
    }
  }

  Future<void> loadSpareParts({
    String? search,
    String? category,
    String? condition,
    double? minPrice,
    double? maxPrice,
    int page = 1,
  }) async {
    try {
      if (page == 1) {
        emit(SparePartsLoading());
      } else {
        emit(SparePartsLoadingMore());
      }

      // Update filters
      _searchQuery = search;
      _selectedCategory = category;
      _selectedCondition = condition;
      _minPrice = minPrice;
      _maxPrice = maxPrice;
      _currentPage = page;

      final response = await repository.getSpareParts(
        search: search,
        category: category,
        condition: condition,
        minPrice: minPrice,
        maxPrice: maxPrice,
        page: page,
      );

      final stateModel = SparePartsStateModel.fromJson(response);

      emit(SparePartsLoaded(
        spareParts: stateModel.spareParts,
        currentPage: stateModel.currentPage,
        lastPage: stateModel.lastPage,
        total: stateModel.total,
      ));
    } catch (e) {
      emit(SparePartsError(message: e.toString()));
    }
  }

  Future<void> loadMore() async {
    if (state is SparePartsLoaded) {
      final currentState = state as SparePartsLoaded;
      if (currentState.currentPage < currentState.lastPage) {
        await loadSpareParts(
          search: _searchQuery,
          category: _selectedCategory,
          condition: _selectedCondition,
          minPrice: _minPrice,
          maxPrice: _maxPrice,
          page: _currentPage + 1,
        );
      }
    }
  }

  Future<void> applyFilters({
    String? search,
    String? category,
    String? condition,
    double? minPrice,
    double? maxPrice,
  }) async {
    await loadSpareParts(
      search: search,
      category: category,
      condition: condition,
      minPrice: minPrice,
      maxPrice: maxPrice,
      page: 1,
    );
  }

  Future<void> resetFilters() async {
    _searchQuery = null;
    _selectedCategory = null;
    _selectedCondition = null;
    _minPrice = null;
    _maxPrice = null;
    _currentPage = 1;
    await loadSpareParts();
  }

  Future<void> loadSparePartDetails(String slug) async {
    try {
      emit(SparePartsLoading());
      final response = await repository.getSparePartDetails(slug);
      final sparePart = SparePartModel.fromJson(response['data']);
      emit(SparePartDetailsLoaded(sparePart: sparePart));
    } catch (e) {
      emit(SparePartsError(message: e.toString()));
    }
  }
}
