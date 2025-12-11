import 'package:flutter/material.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';

class ImageWithPlaceholder extends StatelessWidget {
  final String imageUrl;
  final String? assetFallback;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const ImageWithPlaceholder({
    super.key,
    required this.imageUrl,
    this.assetFallback,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          return Container(
            width: width,
            height: height,
            color: PizzeriaStyle.backgroundColor,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Pizza placeholder animation
                  TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 1500),
                    builder: (context, value, child) {
                      return Transform.rotate(
                        angle: value * 6.28,
                        child: Icon(
                          Icons.local_pizza,
                          size: 50,
                          color: PizzeriaStyle.primaryColor.withOpacity(0.3),
                        ),
                      );
                    },
                  ),
                  CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                        : null,
                    color: PizzeriaStyle.primaryColor,
                    strokeWidth: 3,
                  ),
                ],
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          if (assetFallback != null) {
            return Image.asset(
              assetFallback!,
              width: width,
              height: height,
              fit: fit,
            );
          }
          return Container(
            width: width,
            height: height,
            color: PizzeriaStyle.backgroundColor,
            child: Icon(
              Icons.local_pizza,
              color: PizzeriaStyle.primaryColor.withOpacity(0.5),
              size: 50,
            ),
          );
        },
      ),
    );
  }
}
