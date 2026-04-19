import 'package:food_delivery_app/data/models/food_item_model.dart';

abstract class FoodsListRepository {
  Future<List<Food>> fetchFoodList();
}
