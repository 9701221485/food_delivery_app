import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _carouselShimmer(),
          const SizedBox(height: 16),
          _categoriesShimmer(),
          const SizedBox(height: 16),
          _foodItemShimmer(),
        ],
      ),
    );
  }

  Widget _carouselShimmer() {
    return SizedBox(
      height: 200,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemCount: 5,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: _commonShimmer(width: 300, height: 200, borderRadius: 16),
            );
          }),
    );
  }

  Widget _categoriesShimmer() {
    return SizedBox(
      height: 30,
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemCount: 5,
          itemBuilder: (context, index) {
            return _commonShimmer(width: 80, height: 30, borderRadius: 8);
          }),
    );
  }

  Widget _foodItemShimmer() {
    return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Row(
            children: [
              _commonShimmer(width: 60, height: 60, borderRadius: 1000),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _commonShimmer(width: double.infinity, height: 20),
                    const SizedBox(height: 8),
                    _commonShimmer(width: 150, height: 20),
                    const SizedBox(height: 8),
                    _commonShimmer(width: 100, height: 20),
                  ],
                ),
              )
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
}
