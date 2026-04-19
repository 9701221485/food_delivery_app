import 'package:flutter/material.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/widgets/common_image_view.dart';
import 'package:google_fonts/google_fonts.dart';

class FoodItem extends StatelessWidget {
  final Food food;
  final Function() onFoodItemTap;

  const FoodItem({Key? key, required this.food, required this.onFoodItemTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onFoodItemTap,
      child: Row(
        children: [
          CommonImageView(
              imagePath: food.imageUrl,
              height: 120,
              width: 120,
              fit: BoxFit.cover),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name,
                    style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(1000)),
                      child: Text('\$${food.price.toStringAsFixed(2)}',
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(width: 16),
                    Text('${food.kCal} Kcal',
                        style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w400)),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
