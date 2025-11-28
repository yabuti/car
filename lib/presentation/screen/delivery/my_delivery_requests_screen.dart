import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/delivery/delivery_cubit.dart';
import '../../../logic/cubit/delivery/delivery_state.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/fetch_error_text.dart';

class MyDeliveryRequestsScreen extends StatefulWidget {
  const MyDeliveryRequestsScreen({Key? key}) : super(key: key);

  @override
  State<MyDeliveryRequestsScreen> createState() =>
      _MyDeliveryRequestsScreenState();
}

class _MyDeliveryRequestsScreenState extends State<MyDeliveryRequestsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DeliveryCubit>().loadMyDeliveryRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'My Delivery Requests',
      ),
      body: BlocBuilder<DeliveryCubit, DeliveryState>(
        builder: (context, state) {
          if (state is DeliveryLoading) {
            return const LoadingWidget();
          }

          if (state is DeliveryError) {
            return FetchErrorText(text: state.message);
          }

          if (state is DeliveryRequestsLoaded) {
            if (state.requests.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_shipping_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No delivery requests yet',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await context.read<DeliveryCubit>().loadMyDeliveryRequests();
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.requests.length,
                itemBuilder: (context, index) {
                  final request = state.requests[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Request #${request.id}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (request.status != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getStatusColor(request.status!),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    request.status!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          const Divider(height: 24),
                          _buildInfoRow(
                            Icons.local_shipping,
                            'Vehicle',
                            request.deliveryVehicle,
                          ),
                          const SizedBox(height: 8),
                          _buildInfoRow(
                            Icons.category,
                            'Item Type',
                            request.itemType,
                          ),
                          const SizedBox(height: 8),
                          _buildInfoRow(
                            Icons.location_on,
                            'From',
                            request.startingPoint,
                          ),
                          const SizedBox(height: 8),
                          _buildInfoRow(
                            Icons.place,
                            'To',
                            request.destination,
                          ),
                          if (request.itemDescription != null) ...[
                            const SizedBox(height: 8),
                            _buildInfoRow(
                              Icons.description,
                              'Description',
                              request.itemDescription!,
                            ),
                          ],
                          if (request.createdAt != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              'Requested on: ${_formatDate(request.createdAt!)}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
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

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'in_progress':
        return Colors.purple;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}
