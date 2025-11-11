import 'dart:convert';
import 'package:http/http.dart' as http;';
import '../model/product.dart';

class ApiService {
  final String baseUrl = "https://fakestoreapi.com/products";


  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if(response.statusCode == 200) {
      List jsonData = jsonDecode(response.body);
      return jsonData.map(item) = produ
  }
}