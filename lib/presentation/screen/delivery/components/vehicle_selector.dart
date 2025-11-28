import 'package:flutter/material.dart';
import '../../../../data/model/delivery/delivery_request_model.dart';

class VehicleSelector extends StatelessWidget {
  final List<DeliveryVehicle> vehicles;
  final String? selectedVehicle;
  final Function(String) onVehicleSelected;

  const VehicleSelector({
    Key? key,
    required this.vehicles,
    required this.selectedVehicle,
    required this.onVehicleSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: vehicles.length,
      itemBuilder: (context, index) {
        final vehicle = vehicles[index];
        final isSelected = selectedVehicle == vehicle.name;

        return InkWell(
          onTap: () => onVehicleSelected(vehicle.name),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: isSelected
                    ? const Color(0xFFE9D634)
                    : Colors.grey.shade300,
                width: isSelected ? 3 : 2,
              ),
              borderRadius: BorderRadius.circular(12),
              color: isSelected
                  ? const Color(0xFFE9D634).withOpacity(0.1)
                  : Colors.white,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: const Color(0xFFE9D634).withOpacity(0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Vehicle Image
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Image.asset(
                      vehicle.image,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.local_shipping,
                          size: 48,
                          color: isSelected
                              ? const Color(0xFFE9D634)
                              : Colors.grey,
                        );
                      },
                    ),
                  ),
                ),
                
                // Vehicle Name
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFE9D634)
                        : Colors.grey.shade100,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isSelected)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.check_circle,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      Text(
                        vehicle.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.black : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
