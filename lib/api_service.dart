import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:w3_36panita/user_model.dart';

class ApiService {
  static Future<List<User>> fetchUser() async {
    final response = await http.get(
      Uri.parse("https://696457d1e8ce952ce1f16ed4.mockapi.io/users"),
    );

    if(response.statusCode == 200){
      final List data = jsonDecode(response.body);
      return data.map((e) => User.fromJson(e)).toList();
    }else{
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }
}