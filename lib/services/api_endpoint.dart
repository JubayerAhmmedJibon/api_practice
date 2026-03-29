import 'package:api_practice/services/api_config.dart';

class ApiEndPoints{
  static const String apiUrl = '${ApiConfig.baseUrl}/api/v1';
  static const String getAllPosts = '$apiUrl/products';
  static const String getSinglePosts = '$apiUrl/products';
}