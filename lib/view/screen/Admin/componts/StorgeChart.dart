import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class StorgeChart extends StatelessWidget {
  final String title, svgSrc, amountfile;
  final int numoffiles;

  const StorgeChart({
    super.key,
    required this.title,
    required this.svgSrc,
    required this.amountfile,
    required this.numoffiles,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            svgSrc,
            height: 30,
            width: 30,
            color: Colors.blueAccent,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  "Files: $numoffiles",
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                Text(
                  "Storage: $amountfile",
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
