import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/pre_order/pre_order_cubit.dart';
import '../../../logic/cubit/pre_order/pre_order_state.dart';
import '../../../widgets/custom_app_bar.dart';
import 'components/pre_order_car_card.dart';
import 'components/pre_order_filter.dart';
import 'pre_order_form_screen.dart';

class PreOrderCarsScreen extends StatefulWidget {
  const PreOrderCarsScreen({Key? key}) : super(key: key);

  @override
  State<PreOrderCarsScreen> createState() => _PreOrderCarsScreenState();
}

class _PreOrderCarsScreenState extends State<PreOrderCarsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<PreOrderCubit>().loadCars();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<PreOrderCubit>().loadMoreCars();
    }
  }

  void _showFilterSheet() {
    final cubit = context.read<PreOrderCubit>();
    final state = cubit.state;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => PreOrderFilter(
        models: cubit.availableModels,
        conditions: cubit.availableConditions,
        years: cubit.availableYears,
        initialSearch: state.searchQuery,
        initialModel: state.selectedModel,
        initialCondition: state.selectedCondition,
        initialYear: state.selectedYear,
        initialMinMileage: state.minMileage,
        initialMaxMileage: state.maxMileage,
        onApply: (search, model, condition, year, minMileage, maxMileage) {
          cubit.applyFilters(
            searchQuery: search,
            model: model,
            condition: condition,
            year: year,
            minMileage: minMileage,
            maxMileage: maxMileage,
          );
          Navigator.pop(context);
        },
        onReset: () {
          cubit.resetFilters();
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Pre-Order Cars',
        actions: [
          BlocBuilder<PreOrderCubit, PreOrderState>(
            builder: (context, state) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.filter_list),
                    onPressed: _showFilterSheet,
                  ),
                  if (state.hasActiveFilters)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<PreOrderCubit, PreOrderState>(
        builder: (context, state) {
          if (state.isLoading && state.cars.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.error != null && state.cars.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<PreOrderCubit>().loadCars();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state.cars.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.directions_car_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No cars available for pre-order',
                    style: TextStyle(fontSize: 16),
                  ),
                  if (state.hasActiveFilters) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        context.read<PreOrderCubit>().resetFilters();
                      },
                      child: const Text('Clear Filters'),
                    ),
                  ],
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await context.read<PreOrderCubit>().loadCars();
            },
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: state.cars.length + (state.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == state.cars.length) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final car = state.cars[index];
                return PreOrderCarCard(
                  car: car,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PreOrderFormScreen(car: car),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
