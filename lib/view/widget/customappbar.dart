import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  final String titleappbar;
  final TextEditingController mycontroller;
  final void Function()? onPressedSearch;
  final void Function(String)? onChanged;

  const CustomAppBar({
    super.key,
    required this.titleappbar,
    required this.mycontroller,
    this.onPressedSearch,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Expanded(
            child: Material(
              elevation: 4,
              borderRadius: BorderRadius.circular(12),
              child: TextFormField(
                controller: mycontroller,
                onChanged: onChanged,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      mycontroller.clear();
                      if (onChanged != null) onChanged!(""); // Trigger search again
                    },
                  ),
                  hintText: titleappbar,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  fillColor: Colors.grey.shade100,
                  filled: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
