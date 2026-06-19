import 'dart:convert';

import 'package:dars_7_info/model/car_model.dart';
import 'package:http/http.dart' as http;

class ServiceFood {
  static Future<List<CarModel>?> getCars() async {
    Uri url = Uri.parse(
      "https://6a27bc4a4e1e783349a44f31.mockapi.io/foodmeals",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        print(data);

        return data.map((e) => CarModel.fromJson(e)).toList();
      }

      return null;
    } catch (e) {
        print("Xatolik: $e");

        return null;
    }
  }
}
