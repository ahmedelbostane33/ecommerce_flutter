import 'package:ecommercee/core/constant/color.dart';
import 'package:flutter/material.dart';

class CloudStorageInfo {
  final String svgSrc;
  final String title;
  final String totalStorage;
  final int numOfFiles;
  final int percentage;
  final Color color;

  CloudStorageInfo({
    required this.svgSrc,
    required this.title,
    required this.totalStorage,
    required this.numOfFiles,
    required this.percentage,
    required this.color,
  });
}

List<CloudStorageInfo> demoMyFiles = [
  CloudStorageInfo(
    title: "Documents",
    svgSrc: "assets/AdminDashboard/icons/Documents.svg",
    totalStorage: "1.9GB",
    numOfFiles: 1328,
    percentage: 35,
    color: AppColor.primaryColor,
  ),
  CloudStorageInfo(
    title: "Google Drive",
    svgSrc: "assets/AdminDashboard/icons/google_drive.svg",
    totalStorage: "2.9GB",
    numOfFiles: 1328,
    percentage: 35,
    color: const Color(0xFFFFA113),
  ),
  CloudStorageInfo(
    title: "One Drive",
    svgSrc: "assets/AdminDashboard/icons/one_drive.svg",
    totalStorage: "1GB",
    numOfFiles: 1328,
    percentage: 10,
    color: const Color(0xFFA4CDFF),
  ),
  CloudStorageInfo(
    title: "Dropbox",
    svgSrc: "assets/AdminDashboard/icons/drop_box.svg",
    totalStorage: "7.3GB",
    numOfFiles: 5328,
    percentage: 78,
    color: const Color(0xFF007EE5),
  ),
];
