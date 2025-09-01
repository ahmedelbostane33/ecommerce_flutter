// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:ecommercee/view/models/RecentFile.dart';

// class RecentFileRow extends StatelessWidget {
//   final RecentFile file;

//   const RecentFileRow({super.key, required this.file});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: Row(
//         children: [
//           Expanded(
//             child: Row(
//               children: [
//                 SvgPicture.asset(
//                   file.icon!,
//                   height: 20,
//                   width: 20,
//                 ),
//                 const SizedBox(width: 10),
//                 Text(
//                   file.title!,
//                   style: const TextStyle(color: Colors.white),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 10),
//           Text(file.date!, style: const TextStyle(color: Colors.white70)),
//           const Spacer(),
//           Text(file.size!, style: const TextStyle(color: Colors.white70)),
//         ],
//       ),
//     );
//   }
// }
