import 'package:food_delivery_app/data/models/food_item_model.dart';

abstract class HomeScreenState {}

class HomeScreenLoading extends HomeScreenState {}

class HomeScreenLoaded extends HomeScreenState {
  final List<Food> foodItems;
  final List<Food> hitsOfTheWeek;
  final FoodCategory selectedCategory;

  HomeScreenLoaded(
      {required this.foodItems,
      required this.hitsOfTheWeek,
      required this.selectedCategory});
}

class HomeScreenError extends HomeScreenState {
  final String message;

  HomeScreenError({required this.message});
}
