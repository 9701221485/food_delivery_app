import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/service/location_service.dart';
import 'package:food_delivery_app/state/cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState());
  final LocationService _locationService = LocationService();

  void getCurrentLocation() async {
    try {
      emit(state.copyWith(isLocationLoading: true));
      final pos = await _locationService.getCurrentLocation();
      updateLocation(pos.latitude, pos.longitude);
    } catch (e) {
      emit(state.copyWith(isLocationLoading: false));
    }
  }

  void updateLocation(double lat, double long) async {
    final address = await _locationService.getAddressFromCoordinates(lat, long);
    final distance = _locationService.calculateDistance(lat, long);
    final deliveryFee = _locationService.calculateDeliveryFee(distance);
    final deliveryTime = _locationService.calculateDeliveryTime(distance);
    emit(state.copyWith(
        selectedFood: state.selectedFood,
        quantity: state.quantity,
        cutlery: state.cutlery,
        latitude: lat,
        longitude: long,
        deliveryAddress: address,
        deliveryFee: deliveryFee,
        deliveryTime: deliveryTime,
        isLocationLoading: false));
  }

  void updateDeliveryLocation(double lat, double long) {
    emit(state.copyWith(isLocationLoading: true));
    updateLocation(lat, long);
  }

  void addToCart(Food food) {
    emit(state.copyWith(selectedFood: food, quantity: 1, cutlery: 1));
  }

  void updateQuantityFromDetails(int quantity) {
    if (quantity < 1) return; // Prevent quantity from being less than 1
    emit(state.copyWith(quantity: quantity));
  }

  void updateCutlery(int cutlery) {
    if (cutlery < 0) return; // Prevent cutlery from being negative
    emit(state.copyWith(cutlery: cutlery));
  }

  void updateQuantityFromCart(int quantity) {
    if (quantity < 1) {
      removeItemFromCart();
      return;
    }
    emit(state.copyWith(quantity: quantity));
  }

  void removeItemFromCart() {
    state.selectedFood = null;
    emit(state.copyWith(selectedFood: null, quantity: 0, cutlery: 0));
  }
}
