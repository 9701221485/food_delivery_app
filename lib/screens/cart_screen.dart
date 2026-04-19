import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/cubits/cart_cubit.dart';
import 'package:food_delivery_app/screens/map_screen.dart';
import 'package:food_delivery_app/state/cart_state.dart';
import 'package:food_delivery_app/widgets/common_image_view.dart';
import 'package:food_delivery_app/widgets/cart_stepper.dart';
import 'package:food_delivery_app/widgets/draggable_bottom_sheet.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late CartCubit _cartCubit;

  @override
  void initState() {
    super.initState();
    _cartCubit = BlocProvider.of<CartCubit>(context);
    if (_cartCubit.state.deliveryAddress.isEmpty) {
      _cartCubit.getCurrentLocation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableBottomSheet(
      child: body(),
      initalChildSize: 0.7,
      maxChildSize: 0.8,
    );
  }

  Widget body() {
    return BlocBuilder<CartCubit, CartState>(builder: (context, state) {
      if (state.selectedFood == null) {
        return SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const SizedBox(
                height: 40,
              ),
              Text('Your cart is empty',
                  style: GoogleFonts.inter(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        );
      }
      return Column(
        children: [
          if (state.deliveryTime != 0 && state.isLocationLoading == false)
            Text(
                'We will delivery in ${state.deliveryTime} minutes to the address',
                style: GoogleFonts.inter(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w600)),
          _addressView(state),
          _cartItem(state),
          _culteryAddView(state),
          _deliveryFeeView(state),
          _payButton(state)
        ],
      );
    });
  }

  Widget _commonShimmer(
      {required double width,
      required double height,
      double borderRadius = 8}) {
    return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(borderRadius)),
        ));
  }

  Widget _addressView(CartState state) {
    return (state.isLocationLoading)
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: _commonShimmer(width: double.infinity, height: 20),
          )
        : Padding(
            padding: const EdgeInsets.only(top: 24.0, bottom: 40),
            child: Row(
              children: [
                if (state.deliveryAddress.isNotEmpty)
                  Expanded(
                      child: Text(
                    state.deliveryAddress,
                    style: GoogleFonts.inter(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  )),
                GestureDetector(
                  onTap: () => _navigateToMaps(context, state),
                  child: Text('Change Address',
                      style: GoogleFonts.inter(
                          color: Colors.grey.shade400,
                          fontSize: 14,
                          fontWeight: FontWeight.w400)),
                )
              ],
            ),
          );
  }

  Widget _cartItem(CartState state) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonImageView(
            imagePath: state.selectedFood!.imageUrl,
            height: 60,
            width: 60,
            fit: BoxFit.cover),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(state.selectedFood!.name,
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400)),
              const SizedBox(height: 8),
              CartStepper(
                quantity: state.quantity,
                onIncrement: () {
                  _cartCubit.updateQuantityFromCart(state.quantity + 1);
                },
                onDecrement: () {
                  _cartCubit.updateQuantityFromCart(state.quantity - 1);
                },
              )
            ],
          ),
        ),
        Text('\$${state.totalPrice.toStringAsFixed(2)}',
            style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _culteryAddView(CartState state) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 40.0, bottom: 16.0),
          child: Divider(height: 1, color: Colors.grey.shade200),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Icon(
                Icons.restaurant,
                color: Colors.black,
              ),
            ),
            Text('Cutlery',
                style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500)),
            CartStepper(
              quantity: state.cutlery,
              onIncrement: () {
                _cartCubit.updateCutlery(state.cutlery + 1);
              },
              onDecrement: () {
                _cartCubit.updateCutlery(state.cutlery - 1);
              },
            )
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Divider(height: 1, color: Colors.grey.shade200),
        ),
      ],
    );
  }

  Widget _payButton(CartState state) {
    return state.isLocationLoading == true
        ? _commonShimmer(width: double.infinity, height: 40, borderRadius: 16)
        : state.deliveryAddress.isEmpty
            ? InkWell(
                onTap: () {
                  _navigateToMaps(context, state);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 16.0),
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(16)),
                  child: Text('Please provide delivery address',
                      style: GoogleFonts.inter(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600)),
                ),
              )
            : InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 16.0),
                  width: double.infinity,
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Pay',
                          style: GoogleFonts.inter(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                      Text(
                          '${state.deliveryTime} min · \$${state.finalPrice.toStringAsFixed(2)}',
                          style: GoogleFonts.inter(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              );
  }

  Widget _deliveryFeeView(CartState state) {
    return state.deliveryAddress.isEmpty || state.isLocationLoading
        ? const SizedBox.shrink()
        : Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text('Delivery',
                  style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w500)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Free delivery from \$30',
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.grey.shade400,
                          fontWeight: FontWeight.w400)),
                  Text('\$${state.finalDeliveryFee.toStringAsFixed(2)}',
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w600)),
                ],
              ),
              const SizedBox(height: 80),
            ],
          );
  }

  void _navigateToMaps(BuildContext context, CartState state) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => MapScreen(
                latitude: state.latitude, longitude: state.longitude)));
  }
}
