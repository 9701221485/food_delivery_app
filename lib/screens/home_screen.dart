import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/cubits/home_cubit.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/screens/food_item_details_screen.dart';
import 'package:food_delivery_app/state/home_screen_state.dart';
import 'package:food_delivery_app/utils/string_extensions.dart';
import 'package:food_delivery_app/widgets/food_item.dart';
import 'package:food_delivery_app/widgets/hits_of_the_week_item.dart';
import 'package:food_delivery_app/widgets/shimmer/home_shimmer.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeCubit _homeCubit;
  final ValueNotifier<int> _carouselIIndex = ValueNotifier(0);
  final ScrollController _hitsOfWeekIndicator = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _homeCubit = BlocProvider.of<HomeCubit>(context);
    _homeCubit.fetchFoodItems();
    _carouselIIndex.addListener(_scrollToCurrentCarouselIndex);
  }

  void _scrollToCurrentCarouselIndex() {
    if (_hitsOfWeekIndicator.hasClients) {
      //scroll to middle of the screen
      _hitsOfWeekIndicator.animateTo(
        _carouselIIndex.value * (MediaQuery.of(context).size.width / 4),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: body(),
    );
  }

  Widget body() {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0),
      child: BlocBuilder<HomeCubit, HomeScreenState>(
        builder: (context, state) {
          if (state is HomeScreenLoading) {
            return const HomeShimmer();
          } else if (state is HomeScreenLoaded) {
            return _foodScreen(state); // Replace with actual UI
          } else if (state is HomeScreenError) {
            return Center(child: Text(state.message));
          }
          return Container();
        },
      ),
    );
  }

  Widget _foodScreen(HomeScreenLoaded state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (state.hitsOfTheWeek.isNotEmpty) ...[
            _hitsOfWeek(state.hitsOfTheWeek),
            const SizedBox(height: 40),
          ],
          _categories(state.selectedCategory),
          const SizedBox(height: 20),
          _foodItemsList(state.foodItems)
        ],
      ),
    );
  }

  Widget _hitsOfWeek(List<Food> hitsOfTheWeek) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          'Hits of the Week',
          style: GoogleFonts.inter(
              fontSize: 18, color: Colors.black, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 24),
        CarouselSlider(
          items: hitsOfTheWeek
              .asMap()
              .entries
              .map((entry) => HitsOfTheWeekItem(
                    key: ValueKey(entry.value.id),
                    food: entry.value,
                    index: entry.key,
                    onFoodItemTap: () {
                      _onFoodItemTap(entry.value);
                    },
                  ))
              .toList(),
          options: CarouselOptions(
            height: 250,
            enableInfiniteScroll: false,
            autoPlay: false,
            viewportFraction: 1.0,
            onPageChanged: (index, reason) {
              _carouselIIndex.value = index;
            },
          ),
        ),
        if (hitsOfTheWeek.length > 1) ...[
          const SizedBox(
            height: 12,
          ),
          SizedBox(
            height: 9,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              controller: _hitsOfWeekIndicator,
              child: ValueListenableBuilder<int>(
                valueListenable: _carouselIIndex,
                builder: (context, currentIndex, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: hitsOfTheWeek.asMap().entries.map((entry) {
                      final isActive = currentIndex == entry.key;

                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: (MediaQuery.of(context).size.width - 32) / 4,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: isActive ? Colors.black : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          )
        ]
      ],
    );
  }

  Widget _categories(FoodCategory selectedCategory) {
    return SizedBox(
      height: 34,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => const SizedBox(width: 8),
          itemCount: FoodCategory.values.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                _homeCubit.selectCategory(FoodCategory.values[index]);
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    border: Border.all(
                        color: selectedCategory == FoodCategory.values[index]
                            ? Colors.black
                            : Colors.transparent,
                        width: 1),
                    borderRadius: BorderRadius.circular(12)),
                child: Center(
                    child: Text(
                  FoodCategory.values[index].name.toCapitalize(),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                )),
              ),
            );
          }),
    );
  }

  Widget _foodItemsList(List<Food> foodItems) {
    return foodItems.isEmpty
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text('Sorry, no items available in this category.',
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400)),
          )
        : ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemCount: foodItems.length,
            itemBuilder: (context, index) {
              final food = foodItems[index];
              return FoodItem(
                  key: ValueKey(food.id),
                  food: food,
                  onFoodItemTap: () {
                    _onFoodItemTap(food);
                  });
            });
  }

  void _onFoodItemTap(Food food) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        backgroundColor: Colors.transparent,
        builder: (context) {
          return FoodItemDetailsScreen(food: food);
        });
  }
}
