class PreOrderRequestModel {
  final int? id;
  final int carId;
  final String userName;
  final String userPhone;
  final DateTime preferredDeliveryDate;
  final String? notes;
  final String? status;
  final DateTime? createdAt;

  PreOrderRequestModel({
    this.id,
    required this.carId,
    required this.userName,
    required this.userPhone,
    required this.preferredDeliveryDate,
    this.notes,
    this.status,
    this.createdAt,
  });

  factory PreOrderRequestModel.fromJson(Map<String, dynamic> json) {
    return PreOrderRequestModel(
      id: json['id'],
      carId: json['car_id'] ?? 0,
      userName: json['user_name'] ?? '',
      userPhone: json['user_phone'] ?? '',
      preferredDeliveryDate: json['preferred_delivery_date'] != null
          ? DateTime.parse(json['preferred_delivery_date'])
          : DateTime.now(),
      notes: json['notes'],
      status: json['status'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'car_id': carId,
      'user_name': userName,
      'user_phone': userPhone,
      'preferred_delivery_date': preferredDeliveryDate.toIso8601String(),
      if (notes != null) 'notes': notes,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }
}
