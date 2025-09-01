import 'dart:convert';

import 'package:flutter/material.dart' as flutter;
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rating_dialog/rating_dialog.dart';

void showRatingDialog(flutter.BuildContext context, String orderId) {
  final dialog = RatingDialog(
    initialRating: 1.0,
    title: flutter.Text(
      'Rating Dialog',
      textAlign: flutter.TextAlign.center,
      style: const flutter.TextStyle(
        fontSize: 25,
        fontWeight: flutter.FontWeight.bold,
      ),
    ),
    message: flutter.Text(
      'Tap a star to set your rating. Add more description here if you want.',
      textAlign: flutter.TextAlign.center,
      style: const flutter.TextStyle(fontSize: 15),
    ),
    image: flutter.Image.asset('assets/images/logo.png'),
    submitButtonText: 'Submit',
    commentHint: 'اكتب تعليقك هنا',
    onCancelled: () {
      print("تم إلغاء التقييم");
    },
    onSubmitted: (response) {
      // هنا بتاخد الـ rating والتعليق من المستخدم
      final double rating = response.rating;
      final String comment = response.comment;

      // استدعاء دالة الإرسال
      ratingsubmit(orderId, rating, comment);
    },
  );

  flutter.showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) => dialog,
  );
}

Future<void> ratingsubmit(String orderId, double rating, String comment) async {
  print("Order ID: $orderId, Rating: $rating, Comment: $comment");

  try {
    var response = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/rateOrder'), // ← غيّر الرابط حسب مشروعك
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "orders_id": orderId,
        "rating": rating,
        "comment": comment,
      }),
    );

    var data = jsonDecode(response.body);
    print("Response from API: $data");

    if (response.statusCode == 200 && data['success'] == true) {
      Get.snackbar("تم التقييم", "شكراً لك على التقييم!",
          snackPosition: SnackPosition.BOTTOM);
    } else {
      Get.snackbar("خطأ", "لم يتم إرسال التقييم");
    }
  } catch (e) {
    print("Error while submitting rating: $e");
    Get.snackbar("خطأ", "حدث خطأ أثناء إرسال التقييم");
  }
}
