import '../../../data/model/delivery/delivery_request_model.dart';

abstract class DeliveryState {}

class DeliveryInitial extends DeliveryState {}

class DeliveryLoading extends DeliveryState {}

class DeliverySubmitting extends DeliveryState {}

class DeliverySubmitted extends DeliveryState {
  final String message;

  DeliverySubmitted({required this.message});
}

class DeliveryRequestsLoaded extends DeliveryState {
  final List<DeliveryRequestModel> requests;

  DeliveryRequestsLoaded({required this.requests});
}

class DeliveryError extends DeliveryState {
  final String message;

  DeliveryError({required this.message});
}
