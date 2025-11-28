import '../../../data/model/pre_order/pre_order_state_model.dart';

abstract class PreOrderState extends PreOrderStateModel {
  const PreOrderState({
    super.cars,
    super.isLoading,
    super.error,
    super.currentPage,
    super.hasMore,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  });
}

class PreOrderInitial extends PreOrderState {
  const PreOrderInitial();
}

class PreOrderLoading extends PreOrderState {
  const PreOrderLoading({
    super.cars,
    super.currentPage,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  }) : super(isLoading: true);
}

class PreOrderLoaded extends PreOrderState {
  const PreOrderLoaded({
    required super.cars,
    super.currentPage,
    super.hasMore,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  });
}

class PreOrderError extends PreOrderState {
  final String message;

  const PreOrderError({
    required this.message,
    super.cars,
    super.currentPage,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  }) : super(error: message);
}

class PreOrderSubmitting extends PreOrderState {
  const PreOrderSubmitting({
    super.cars,
    super.currentPage,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  });
}

class PreOrderSubmitted extends PreOrderState {
  final String message;

  const PreOrderSubmitted({
    required this.message,
    super.cars,
    super.currentPage,
    super.searchQuery,
    super.selectedModel,
    super.selectedCondition,
    super.selectedYear,
    super.minMileage,
    super.maxMileage,
  });
}
