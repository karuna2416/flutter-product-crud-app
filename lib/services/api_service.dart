import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio(BaseOptions(baseUrl: "https://dummyjson.com"));

  Future<List> getProducts(int skip) async {
    final res = await dio.get("/products?limit=10&skip=$skip");
    return res.data['products'];
  }

  Future addProduct(Map data) async {
    await dio.post("/products/add", data: data);
  }

  Future updateProduct(int id, Map data) async {
    await dio.put("/products/$id", data: data);
  }

  Future deleteProduct(int id) async {
    await dio.delete("/products/$id");
  }
}
