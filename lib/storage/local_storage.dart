import 'package:hive_flutter/hive_flutter.dart';
import '../models/product_model.dart';

class LocalStorage {
  static Future init() async {
    await Hive.initFlutter();
    await Hive.openBox('productsBox');
  }

  static void saveProducts(List<Product> list) {
    final box = Hive.box('productsBox');
    box.put('data', list.map((e) => e.toJson()).toList());
  }

  static List<Product> getProducts() {
    final box = Hive.box('productsBox');
    final data = box.get('data', defaultValue: []);
    return (data as List).map((e) => Product.fromJson(e)).toList();
  }
}
