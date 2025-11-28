import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/spare_parts/spare_parts_cubit.dart';
import '../../../logic/cubit/spare_parts/spare_parts_state.dart';
import '../../../data/model/spare_parts/spare_part_model.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/fetch_error_text.dart';
import 'components/spare_part_card.dart';
import 'components/spare_parts_filter.dart';

class SparePartsScreen extends StatefulWidget {
  const SparePartsScreen({Key? key}) : super(key: key);

  @override
  State<SparePartsScreen> createState() => _SparePartsScreenState();
}

class _SparePartsScreenState extends State<SparePartsScreen> {
  final ScrollController _scrollController = ScrollController();
  
  List<SparePartCategory> _categories = [];
  List<String> _conditions = [];
  
  String? _searchQuery;
  String? _selectedCategory;
  String? _selectedCondition;
  double? _minPrice;
  double? _maxPrice;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  void _loadInitialData() {
    context.read<SparePartsCubit>().loadCategories();
    context.read<SparePartsCubit>().loadSpareParts();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<SparePartsCubit>().loadMore();
    }
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SparePartsFilter(
        categories: _categories,
        conditions: _conditions,
        initialSearch: _searchQuery,
        initialCategory: _selectedCategory,
        initialCondition: _selectedCondition,
        initialMinPrice: _minPrice,
        initialMaxPrice: _maxPrice,
        onApply: (search, category, condition, minPrice, maxPrice) {
          setState(() {
            _searchQuery = search;
            _selectedCategory = category;
            _selectedCondition = condition;
            _minPrice = minPrice;
            _maxPrice = maxPrice;
          });
          context.read<SparePartsCubit>().applyFilters(
                search: search,
                category: category,
                condition: condition,
                minPrice: minPrice,
                maxPrice: maxPrice,
              );
          Navigator.pop(context);
        },
        onReset: () {
          setState(() {
            _searchQuery = null;
            _selectedCategory = null;
            _selectedCondition = null;
            _minPrice = null;
            _maxPrice = null;
          });
          context.read<SparePartsCubit>().resetFilters();
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Spare Parts',
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: BlocConsumer<SparePartsCubit, SparePartsState>(
        listener: (context, state) {
          if (state is SparePartsCategoriesLoaded) {
            setState(() {
              _categories = state.categories;
              _conditions = state.conditions;
            });
          }
        },
        builder: (context, state) {
          if (state is SparePartsLoading) {
            return const LoadingWidget();
          }

          if (state is SparePartsError) {
            return FetchErrorText(text: state.message);
          }

          if (state is SparePartsLoaded) {
            if (state.spareParts.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No spare parts found',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Try adjusting your filters',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<SparePartsCubit>().loadSpareParts(
                      search: _searchQuery,
                      category: _selectedCategory,
                      condition: _selectedCondition,
                      minPrice: _minPrice,
                      maxPrice: _maxPrice,
                    );
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.spareParts.length + 1,
                itemBuilder: (context, index) {
                  if (index == state.spareParts.length) {
                    if (state.currentPage < state.lastPage) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return const SizedBox(height: 16);
                  }

                  return SparePartCard(
                    sparePart: state.spareParts[index],
                  );
                },
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
