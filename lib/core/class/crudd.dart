import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:ecommercee/core/class/statusrequest.dart';
import 'package:ecommercee/core/functions/checkinternet.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Crudd {
  Future<Either<StatusRequest, Map>> getdata(String linkurl, Map data) async {
    if (await checkInternet()) {
      try {
        final uri = Uri.parse(linkurl).replace(
          queryParameters: data.map((key, value) => MapEntry(key.toString(), value.toString())),
        );

        debugPrint("Request URL: $uri");
        var response = await http.get(uri);
        debugPrint("Status Code: ${response.statusCode}");

        if (response.statusCode != 200) {
          debugPrint("Request failed with status: ${response.statusCode}");
          return const Left(StatusRequest.serverfailure);
        }

        try {
          var jsonResponse = jsonDecode(response.body);

          if (jsonResponse is Map) {
            debugPrint("Received Map: $jsonResponse");
            return Right(jsonResponse);
          } else if (jsonResponse is List && jsonResponse.isNotEmpty) {
            debugPrint("Received List: $jsonResponse");
            return Right(jsonResponse.first as Map);
          } else {
            debugPrint("Unexpected JSON structure");
            return const Left(StatusRequest.serverfailure);
          }
        } catch (e) {
          debugPrint("Error parsing JSON: $e");
          return const Left(StatusRequest.serverfailure);
        }
      } catch (e) {
        debugPrint("HTTP request error: $e");
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}

