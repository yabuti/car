import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/spare_parts/spare_parts_cubit.dart';
import '../../../logic/cubit/spare_parts/spare_parts_state.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_image.dart';
import '../../../widgets/loading_widget.dart';
import '../../../widgets/fetch_error_text.dart';

class SparePartDetailsScreen extends StatefulWidget {
  final String slug;

  const SparePartDetailsScreen({
    Key? key,
    required this.slug,
  }) : super(key: key);

  @override
  State<SparePartDetailsScreen> createState() => _SparePartDetailsScreenState();
}

class _SparePartDetailsScreenState extends State<SparePartDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SparePartsCubit>().loadSparePartDetails(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Spare Part Details',
      ),
      body: BlocBuilder<SparePartsCubit, SparePartsState>(
        builder: (context, state) {
          if (state is SparePartsLoading) {
            return const LoadingWidget();
          }

          if (state is SparePartsError) {
            return FetchErrorText(text: state.message);
          }

          if (state is SparePartDetailsLoaded) {
            final sparePart = state.sparePart;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  CustomImage(
                    path: sparePart.image ?? '',
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Name
                        Text(
                          sparePart.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Price
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Price:',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '\$${sparePart.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Details Card
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _buildDetailRow(
                                  'Condition',
                                  sparePart.condition ?? 'N/A',
                                ),
                                const Divider(),
                                _buildDetailRow(
                                  'Category',
                                  sparePart.category?.name ?? 'Uncategorized',
                                ),
                                const Divider(),
                                _buildDetailRow(
                                  'Compatible Models',
                                  sparePart.compatibleModels ?? 'N/A',
                                ),
                                if (sparePart.sellerName != null) ...[
                                  const Divider(),
                                  _buildDetailRow(
                                    'Seller',
                                    sparePart.sellerName!,
                                  ),
                                ],
                                if (sparePart.sellerContact != null) ...[
                                  const Divider(),
                                  _buildDetailRow(
                                    'Contact',
                                    sparePart.sellerContact!,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Description
                        if (sparePart.description != null) ...[
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            sparePart.description!,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                        
                        // Contact Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // TODO: Implement contact functionality
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Contact seller feature coming soon'),
                                ),
                              );
                            },
                            icon: const Icon(Icons.phone),
                            label: const Text('Contact Seller'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
