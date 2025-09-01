import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCardHome extends StatelessWidget {
  final String title;
  final String desc;
  final String discount;
  final String imageUrl; // 👈 نضيف الصورة هنا
  final OnTap? onTap;

  const CustomCardHome({
    super.key,
    required this.title,
    required this.desc,
    required this.discount,
    required this.imageUrl, this.onTap, 

  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      width: 250,
      height: 180,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Image.network(
              imageUrl,
              width: 250,
              height: 180,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 250,
                  height: 180,
                  color: Colors.grey,
                  child: const Center(
                    child: Icon(Icons.broken_image, size: 40),
                  ),
                );
              },
            ),
            Container(
              width: 250,
              height: 180,
              color: Colors.black.withOpacity(0.4),
            ),
            // النصوص
            Positioned(
              left: 20,
              top: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    desc,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // الخصم (الدائرة فوق اليمين)
            Positioned(
              top: 15,
              right: 15,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  "$discount%",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
               
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
