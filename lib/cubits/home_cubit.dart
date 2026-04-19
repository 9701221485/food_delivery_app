import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/data/foods_list_repository_impl.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/domain/foods_list_repository.dart';
import 'package:food_delivery_app/state/home_screen_state.dart';

class HomeCubit extends Cubit<HomeScreenState> {
  HomeCubit() : super(HomeScreenLoading());
  final FoodsListRepository _foodsListRepository = FoodsListRepositoryImpl();
  FoodCategory _selectedCategory = FoodCategory.salad;
  List<Food> _foodItems = [];

  void fetchFoodItems() async {
    try {
      emit(HomeScreenLoading());
      _foodItems = await _foodsListRepository.fetchFoodList();
      processFoodItems();
    } catch (e) {
      emit(HomeScreenError(message: e.toString()));
    }
  }

  void processFoodItems() {
    final hitsOfTheWeek = _foodItems.where((food) => food.isHit).toList();
    final filteredFoodItems =
        _foodItems.where((food) => food.category == _selectedCategory).toList();
    emit(HomeScreenLoaded(
        foodItems: filteredFoodItems,
        hitsOfTheWeek: hitsOfTheWeek,
        selectedCategory: _selectedCategory));
  }

  void selectCategory(FoodCategory category) {
    _selectedCategory = category;
    processFoodItems();
  }
}
