

// ignore: library_prefixes
import 'package:ecommercee/constants.dart' as AppColor;
import 'package:ecommercee/controller/delivery/deliveryApproving_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Deliveysetting extends StatelessWidget {
  const Deliveysetting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("الإعدادات"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          // ✅ صورة البروفايل
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.deepPurple[100],
                  child: const Icon(Icons.person, size: 60, color: Colors.white),
                ),
                const SizedBox(height: 10),
                const Text(
                  "اسم المندوب",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Text("example@email.com",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),

          // ✅ إعدادات
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.dark_mode_outlined),
                        title: Text("الوضع الليلي"),
                        trailing: Switch(value: false, onChanged: null),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.notifications_outlined),
                        title: Text("الإشعارات"),
                        trailing: Switch(value: true, onChanged: null),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.location_on_outlined),
                        title: Text("العنوان"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.shopping_cart_outlined),
                        title: Text("طلباتي"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.archive_outlined),
                        title: Text("الأرشيف"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.help_outline),
                        title: Text("معلومات عنا"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.phone),
                        title: Text("تواصل معنا"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ✅ زر Logout تحت
          Padding(
            padding: const EdgeInsets.all(15),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                // هنا تضيف الكود بتاع تسجيل الخروج بعدين
              },
              icon: const Icon(Icons.exit_to_app, color: Colors.white),
              label: const Text(
                "تسجيل الخروج",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          )
        ],
      ),
    );
  }
}