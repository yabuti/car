import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/delivery/delivery_cubit.dart';
import '../../../logic/cubit/delivery/delivery_state.dart';
import '../../../data/model/delivery/delivery_request_model.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/primary_button.dart';
import 'components/vehicle_selector.dart';

class DeliveryRequestScreen extends StatefulWidget {
  const DeliveryRequestScreen({Key? key}) : super(key: key);

  @override
  State<DeliveryRequestScreen> createState() => _DeliveryRequestScreenState();
}

class _DeliveryRequestScreenState extends State<DeliveryRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _startingPointController = TextEditingController();
  final _destinationController = TextEditingController();
  final _itemDescriptionController = TextEditingController();
  
  String? _selectedVehicle;
  String? _selectedItemType;
  
  final List<DeliveryVehicle> _vehicles = [
    DeliveryVehicle(name: 'Isuzu', image: 'assets/images/isuzu.webp'),
    DeliveryVehicle(name: 'Pickup', image: 'assets/images/pickup.webp'),
    DeliveryVehicle(name: 'Minivan', image: 'assets/images/minivan.webp'),
    DeliveryVehicle(name: 'Crane', image: 'assets/images/crane.webp'),
  ];
  
  final List<String> _itemTypes = ['Car', 'Spare Part', 'Other'];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _startingPointController.dispose();
    _destinationController.dispose();
    _itemDescriptionController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedVehicle == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select a delivery vehicle'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final request = DeliveryRequestModel(
        userName: _nameController.text,
        userEmail: _emailController.text,
        userPhone: _phoneController.text,
        startingPoint: _startingPointController.text,
        destination: _destinationController.text,
        deliveryVehicle: _selectedVehicle!,
        itemType: _selectedItemType ?? 'Other',
        itemDescription: _itemDescriptionController.text.isEmpty
            ? null
            : _itemDescriptionController.text,
      );

      context.read<DeliveryCubit>().submitDeliveryRequest(request);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Request Delivery Service',
      ),
      body: BlocConsumer<DeliveryCubit, DeliveryState>(
        listener: (context, state) {
          if (state is DeliverySubmitted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.green,
              ),
            );
            // Clear form
            _formKey.currentState?.reset();
            _nameController.clear();
            _emailController.clear();
            _phoneController.clear();
            _startingPointController.clear();
            _destinationController.clear();
            _itemDescriptionController.clear();
            setState(() {
              _selectedVehicle = null;
              _selectedItemType = null;
            });
            context.read<DeliveryCubit>().resetState();
          } else if (state is DeliveryError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isSubmitting = state is DeliverySubmitting;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Delivery Service Request Form',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Fill in the details below to request a delivery service',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Contact Information
                  const Text(
                    'Contact Information',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Full Name *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      labelText: 'Phone *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.phone),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  // Delivery Details
                  const Text(
                    'Delivery Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _startingPointController,
                    decoration: const InputDecoration(
                      labelText: 'Starting Point / Pickup Location *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter starting point';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  TextFormField(
                    controller: _destinationController,
                    decoration: const InputDecoration(
                      labelText: 'Destination / Delivery Location *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.place),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter destination';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),

                  // Map (Optional - can be replaced with actual map integration)
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.map, size: 48, color: Colors.grey),
                          SizedBox(height: 8),
                          Text(
                            'Map View',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Vehicle Selection
                  const Text(
                    'Select Delivery Vehicle *',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  VehicleSelector(
                    vehicles: _vehicles,
                    selectedVehicle: _selectedVehicle,
                    onVehicleSelected: (vehicle) {
                      setState(() {
                        _selectedVehicle = vehicle;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Item Type
                  DropdownButtonFormField<String>(
                    value: _selectedItemType,
                    decoration: const InputDecoration(
                      labelText: 'Type of Item *',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.category),
                    ),
                    items: _itemTypes.map((type) {
                      return DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedItemType = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select item type';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Item Description
                  TextFormField(
                    controller: _itemDescriptionController,
                    decoration: const InputDecoration(
                      labelText: 'Item Description (Optional)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.description),
                    ),
                    maxLines: 4,
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isSubmitting ? null : _submitForm,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFFE9D634),
                        foregroundColor: Colors.black,
                      ),
                      child: isSubmitting
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.black,
                                ),
                              ),
                            )
                          : const Text(
                              'Submit Delivery Request',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
