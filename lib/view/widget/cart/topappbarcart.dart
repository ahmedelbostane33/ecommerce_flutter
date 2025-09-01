import 'package:flutter/material.dart';

class TopAppbarCart extends StatelessWidget {
  final String title;
  const TopAppbarCart({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: Colors.black,
    );
  }
}
