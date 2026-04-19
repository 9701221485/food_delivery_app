import 'package:food_delivery_app/data/models/food_item_model.dart';

class CartState {
  Food? selectedFood;
  int quantity;
  int cutlery;

  final String deliveryAddress;
  final double? latitude;
  final double? longitude;

  final int deliveryTime;
  final double deliveryFee;
  final bool isLocationLoading;

  CartState({
    this.selectedFood,
    this.quantity = 1,
    this.cutlery = 1,
    this.deliveryAddress = "",
    this.deliveryTime = 0,
    this.deliveryFee = 0.0,
    this.isLocationLoading = false,
    this.latitude,
    this.longitude,
  });

  double get totalPrice {
    if (selectedFood == null) return 0.0;
    return selectedFood!.price * quantity;
  }

  double get finalPrice {
    return totalPrice + finalDeliveryFee;
  }

  double get finalDeliveryFee {
    return deliveryFee < 30 ? 0 : deliveryFee;
  }

  CartState copyWith(
      {Food? selectedFood,
      int? quantity,
      int? cutlery,
      String? deliveryAddress,
      double? deliveryFee,
      int? deliveryTime,
      bool? isLocationLoading,
      double? latitude,
      double? longitude}) {
    return CartState(
      selectedFood: selectedFood ?? this.selectedFood,
      quantity: quantity ?? this.quantity,
      cutlery: cutlery ?? this.cutlery,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      isLocationLoading: isLocationLoading ?? this.isLocationLoading,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
