import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/cubits/cart_cubit.dart';
import 'package:food_delivery_app/data/models/food_item_model.dart';
import 'package:food_delivery_app/screens/cart_screen.dart';
import 'package:food_delivery_app/state/cart_state.dart';
import 'package:food_delivery_app/widgets/common_image_view.dart';
import 'package:food_delivery_app/widgets/draggable_bottom_sheet.dart';
import 'package:google_fonts/google_fonts.dart';

class FoodItemDetailsScreen extends StatefulWidget {
  final Food food;
  const FoodItemDetailsScreen({Key? key, required this.food}) : super(key: key);

  @override
  State<FoodItemDetailsScreen> createState() => _FoodItemDetailsScreenState();
}

class _FoodItemDetailsScreenState extends State<FoodItemDetailsScreen> {
  late CartCubit _cartCubit;

  @override
  void initState() {
    super.initState();
    _cartCubit = BlocProvider.of<CartCubit>(context);
    _cartCubit.addToCart(widget.food);
  }

  @override
  Widget build(BuildContext context) {
    return DraggableBottomSheet(
      initalChildSize: 0.7,
      maxChildSize: 0.8,
      child: body(),
    );
  }

  Widget body() {
    return Column(
      children: [
        const SizedBox(
          height: 40,
        ),
        CommonImageView(
            imagePath: widget.food.imageUrl,
            height: 200,
            width: 200,
            fit: BoxFit.cover),
        const SizedBox(
          height: 40,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.food.name,
              style: GoogleFonts.inter(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              widget.food.description,
              style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w400),
            ),
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        Container(
          padding: const EdgeInsets.all(16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildInfoRow('Kcal', widget.food.price.toInt()),
              _buildInfoRow('grams', widget.food.kCal),
              _buildInfoRow('Proteins', widget.food.price.toInt()),
              _buildInfoRow('fats', widget.food.kCal),
              _buildInfoRow('carbs', widget.food.price.toInt()),
            ],
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        _quantityAndAddToCart()
      ],
    );
  }

  Widget _buildInfoRow(String label, int value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(value.toString(),
            style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(label,
            style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w400)),
      ],
    );
  }

  Widget _quantityAndAddToCart() {
    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [_quantityStepper(), _addToCartButton()],
      ),
    );
  }

  Widget _addToCartButton() {
    return ElevatedButton(
        onPressed: () {
          _onAddToCartTap();
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16))),
        child: BlocBuilder<CartCubit, CartState>(builder: (context, state) {
          return Row(
            children: [
              Text('Add to Cart',
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w600)),
              const SizedBox(
                width: 8,
              ),
              Text('\$${state.totalPrice.toStringAsFixed(2)}',
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w600)),
            ],
          );
        }));
  }

  Widget _quantityStepper() {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final quantity = state.quantity;
        return Container(
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(16)),
              color: Colors.grey.shade200),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                    onPressed: () {
                      _cartCubit.updateQuantityFromDetails(quantity - 1);
                    },
                    icon: Icon(
                      Icons.remove,
                      color: quantity == 1 ? Colors.grey : Colors.black,
                    )),
              ),
              Text(quantity.toString(),
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w600)),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                    onPressed: () {
                      _cartCubit.updateQuantityFromDetails(quantity + 1);
                    },
                    icon: const Icon(
                      Icons.add,
                      color: Colors.black,
                    )),
              ),
            ],
          ),
        );
      },
    );
  }

  void _onAddToCartTap() {
    Navigator.of(context).pop();
    Future.delayed(const Duration(milliseconds: 100), () {
      showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          backgroundColor: Colors.transparent,
          builder: (context) {
            return const CartScreen();
          });
    });
  }
}
