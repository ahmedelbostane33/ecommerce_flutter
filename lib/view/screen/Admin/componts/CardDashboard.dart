import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final String changeText;
  final String? percentage;
  final IconData? icon;
  final Color? color;

  const DashboardCard({
    super.key,
    required this.title,
    required this.value,
    required this.changeText,
    this.percentage,
    this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(68, 96, 31, 216),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // العنوان
            Text(
              title,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // الرقم والايقونة
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: (color ?? Colors.blue).withOpacity(0.2),
                  child: Icon(icon ?? Icons.analytics, color: color ?? Colors.blue),
                ),
                const SizedBox(width: 12),
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // التغيير او النسبة
            if (percentage != null)
              Text(
                percentage!,
                style: TextStyle(
                  color: (color ?? Colors.blue).withOpacity(0.8),
                  fontSize: 12,
                ),
              )
            else
              Text(
                changeText,
                style: TextStyle(
                  color: (color ?? Colors.blue).withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
