import 'dart:convert';
import 'package:http/http.dart' as http;

class NotificationService {
  static Future<void> sendNotification({
    required String to,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    const String serverKey =
        'YOUR_FCM_SERVER_KEY'; // Replace with your FCM server key
    const String fcmUrl = 'https://fcm.googleapis.com/fcm/send';

    final Map<String, dynamic> message = {
      'to': to,
      'notification': {
        'title': title,
        'body': body,
      },
      'data': data ?? {},
    };

    try {
      final http.Response response = await http.post(
        Uri.parse(fcmUrl),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'key=$serverKey',
        },
        body: jsonEncode(message),
      );

      if (response.statusCode == 200) {
        print('Notification sent successfully!');
      } else {
        print(
            'Failed to send notification. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('Error sending notification: $e');
    }
  }
}
