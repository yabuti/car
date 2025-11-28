import 'package:flutter_bloc/flutter_bloc.dart';
import 'delivery_state.dart';
import '../../../data/model/delivery/delivery_request_model.dart';
import '../../repository/delivery_repository.dart';

class DeliveryCubit extends Cubit<DeliveryState> {
  final DeliveryRepository repository;

  DeliveryCubit({required this.repository}) : super(DeliveryInitial());

  Future<void> submitDeliveryRequest(DeliveryRequestModel request) async {
    try {
      emit(DeliverySubmitting());
      final response = await repository.submitDeliveryRequest(request);
      emit(DeliverySubmitted(
        message: response['message'] ?? 'Delivery request submitted successfully!',
      ));
    } catch (e) {
      emit(DeliveryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> loadMyDeliveryRequests() async {
    try {
      emit(DeliveryLoading());
      final response = await repository.getMyDeliveryRequests();
      
      final requests = (response['data'] as List?)
              ?.map((item) => DeliveryRequestModel.fromJson(item))
              .toList() ??
          [];

      emit(DeliveryRequestsLoaded(requests: requests));
    } catch (e) {
      emit(DeliveryError(message: e.toString().replaceAll('Exception: ', '')));
    }
  }

  void resetState() {
    emit(DeliveryInitial());
  }
}
