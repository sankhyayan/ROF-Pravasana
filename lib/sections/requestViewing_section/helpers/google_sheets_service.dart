import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:website/core/constants.dart';

class GoogleSheetsService {
  static Future<void> submitFormData({
    required BuildContext context,
    required String name,
    required String email,
    required String mobile,
    required bool agreed,
  }) async {
    try {
      // Prepare JSON
      final jsonBody = jsonEncode({
        "name": name,
        "email": email,
        "mobile": mobile,
        "agreed": agreed,
      });

      // ✅ Append as query param
      final url = Uri.parse(
        "${AppConst.googleAppScriptURL}?data=${Uri.encodeComponent(jsonBody)}",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final responseData = jsonDecode(response.body);

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("✅ ${responseData['status']}")),
          );
        }
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("❌ Error: ${response.body}")),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("⚠️ Submission failed: $e")),
        );
      }
    }
  }
}
