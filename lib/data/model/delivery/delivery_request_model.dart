class DeliveryRequestModel {
  final int? id;
  final String userName;
  final String userEmail;
  final String userPhone;
  final String startingPoint;
  final String destination;
  final String deliveryVehicle;
  final String itemType;
  final String? itemDescription;
  final String? status;
  final DateTime? createdAt;

  DeliveryRequestModel({
    this.id,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.startingPoint,
    required this.destination,
    required this.deliveryVehicle,
    required this.itemType,
    this.itemDescription,
    this.status,
    this.createdAt,
  });

  factory DeliveryRequestModel.fromJson(Map<String, dynamic> json) {
    return DeliveryRequestModel(
      id: json['id'],
      userName: json['user_name'] ?? '',
      userEmail: json['user_email'] ?? '',
      userPhone: json['user_phone'] ?? '',
      startingPoint: json['starting_point'] ?? '',
      destination: json['destination'] ?? '',
      deliveryVehicle: json['delivery_vehicle'] ?? '',
      itemType: json['item_type'] ?? '',
      itemDescription: json['item_description'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user_name': userName,
      'user_email': userEmail,
      'user_phone': userPhone,
      'starting_point': startingPoint,
      'destination': destination,
      'delivery_vehicle': deliveryVehicle,
      'item_type': itemType,
      if (itemDescription != null) 'item_description': itemDescription,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }
}

class DeliveryVehicle {
  final String name;
  final String image;

  DeliveryVehicle({
    required this.name,
    required this.image,
  });
}
