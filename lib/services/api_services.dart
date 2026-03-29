import 'dart:convert';

import 'package:api_practice/model/prodduct_model.dart';
import 'package:api_practice/services/api_endpoint.dart';
import 'package:http/http.dart' as http;
class ApiServices {
  static Future<List<ProductModel>> getData() async {
    try {
      final response = await http.get(Uri.parse(ApiEndPoints.getAllPosts));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return jsonData
            .map<ProductModel>((e) => ProductModel.fromJson(e))
            .toList();
      }

      return [];
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }
  static Future<ProductModel?> getSingleProduct(String id)async{
    try {
      final response = await http.get(
          Uri.parse('${ApiEndPoints.getSinglePosts}/$id'));
      if (response.statusCode == 200){
        final jsonData = jsonDecode(response.body);
        return ProductModel.fromJson(jsonData);
      }else{
        print('Error: ${response.statusCode}');
      }
    }catch(e){
      print(e.toString());
    }
  }

}
