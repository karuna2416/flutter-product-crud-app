import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService api;

  ProductRepository(this.api);

  Future<List<Product>> fetchProducts(int skip) async {
    final data = await api.getProducts(skip);
    return data.map<Product>((e) => Product.fromJson(e)).toList();
  }

  add(Product product) async {
    return await api.addProduct(product.toJson());
  }

  update(Product product) async {
    return await api.updateProduct(product.id!, product.toJson());
  }

  Future<void> delete(int id) async {
    await api.deleteProduct(id);
  }
}
