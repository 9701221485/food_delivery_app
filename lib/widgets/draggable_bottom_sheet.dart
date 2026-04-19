import 'package:flutter/material.dart';

class DraggableBottomSheet extends StatelessWidget {
  final double initalChildSize;
  final double minChildSize;
  final double maxChildSize;
  final Widget child;
  const DraggableBottomSheet({
    super.key,
    this.initalChildSize = 0.65,
    this.minChildSize = 0.4,
    this.maxChildSize = 0.7,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        expand: false,
        initialChildSize: initalChildSize,
        minChildSize: minChildSize,
        maxChildSize: maxChildSize,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
            child: Column(
              children: [
                const SizedBox(
                  height: 8,
                ),
                Container(
                  width: 60,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(4))),
                ),
                const SizedBox(
                  height: 12,
                ),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(24))),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Container(
                        padding: const EdgeInsets.all(16.0),
                        child: child,
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        });
  }
}
