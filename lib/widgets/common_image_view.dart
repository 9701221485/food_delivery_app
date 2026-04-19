import 'package:flutter/material.dart';

class CommonImageView extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final bool isCircleImage;

  const CommonImageView(
      {Key? key,
      required this.imagePath,
      this.height,
      this.width,
      this.fit,
      this.isCircleImage = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return isCircleImage
        ? ClipOval(
            child: imageView(),
          )
        : imageView();
  }

  Image imageView() {
    return imagePath.contains('http')
        ? Image.network(
            imagePath,
            height: height,
            width: width,
            fit: fit,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: height,
                width: width,
                color: Colors.grey.shade200,
                child: Icon(
                  Icons.food_bank_outlined,
                  color: Colors.grey,
                  size: (height ?? 0) / 2.0,
                ),
              );
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: height,
                width: width,
                color: Colors.grey.shade200,
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.grey),
                  ),
                ),
              );
            },
          )
        : Image.asset(
            imagePath,
            height: height,
            width: width,
            fit: fit,
          );
  }
}
