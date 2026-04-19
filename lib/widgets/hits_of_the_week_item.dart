import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/widgets/common_image_view.dart';
import 'package:google_fonts/google_fonts.dart';

class HitsOfTheWeekItem extends StatelessWidget {
  final Food food;
  final int index;
  final Function() onFoodItemTap;

  const HitsOfTheWeekItem(
      {super.key,
      required this.food,
      required this.index,
      required this.onFoodItemTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onFoodItemTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: MediaQuery.of(context).size.width - 32,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                    colors: _gradientColor(),
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight)),
            child: Column(
              children: [
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(food.name,
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(16)),
                        child: Text('\$${food.price.toStringAsFixed(2)}',
                            style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Center(
                child: CommonImageView(
                    imagePath: food.imageUrl,
                    height: 160,
                    width: 160,
                    fit: BoxFit.cover),
              ))
        ],
      ),
    );
  }

  List<Color> _gradientColor() {
    if (index % 2 == 0) {
      return [
        const Color(0xFF96C5FA),
        const Color(0xFFBBC8FB),
        const Color(0xFF929DC3)
      ];
    } else {
      return [
        const Color(0xFFDEAAEB),
        const Color(0xFFEBC7E2),
        const Color(0xFFF3DBDB)
      ];
    }
  }
}
