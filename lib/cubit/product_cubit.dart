import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karuna_task/repository/product_repo.dart';
import '../models/product_model.dart';
import '../storage/local_storage.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repo;

  ProductCubit(this.repo) : super(ProductInitial());

  List<Product> allProducts = [];
  int skip = 0;
  bool isFetching = false;

  Future<void> fetchProducts({bool isLoadMore = false}) async {
    if (isFetching) return;
    isFetching = true;
    if (!isLoadMore) {
      emit(ProductLoading());
      if (allProducts.isEmpty) {
        final local = LocalStorage.getProducts();
        if (local.isNotEmpty) {
          allProducts = List.from(local);
          emit(ProductLoaded(allProducts, true));
        }
      }
      skip = 0;
    }
    try {
      final data = await repo.fetchProducts(skip);
      skip += 10;
      if (data.isNotEmpty) {
        for (var item in data) {
          final index = allProducts.indexWhere((e) => e.id == item.id);
          if (index != -1) {
            allProducts[index] = item;
          } else {
            allProducts.add(item);
          }
        }
      }
      LocalStorage.saveProducts(allProducts);
      emit(ProductLoaded(List.from(allProducts), data.isNotEmpty));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
    isFetching = false;
  }

  void search(String query) {
    final filtered = allProducts
        .where((e) => e.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
    emit(ProductLoaded(filtered, false));
  }

  Future<void> deleteProduct(int id) async {
    try {
      if (id < 1000000000000) {
        await repo.delete(id);
      }
      allProducts.removeWhere((e) => e.id == id);
      LocalStorage.saveProducts(allProducts);
      emit(ProductLoaded(List.from(allProducts), true));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      final newProduct = Product(
        id: DateTime.now().millisecondsSinceEpoch,
        title: product.title,
        description: product.description,
        price: product.price,
        thumbnail: null,
      );
      await repo.add(newProduct);
      allProducts.insert(0, newProduct);
      LocalStorage.saveProducts(allProducts);
      emit(ProductLoaded(List.from(allProducts), true));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      final index = allProducts.indexWhere((e) => e.id == product.id);
      if (index != -1) {
        final old = allProducts[index];
        final updatedProduct = Product(
          id: product.id,
          title: product.title,
          description: product.description,
          price: product.price,
          thumbnail:
              (product.thumbnail != null && product.thumbnail!.isNotEmpty)
              ? product.thumbnail
              : old.thumbnail,
        );
        if (product.id! < 1000000000000) {
          await repo.update(updatedProduct);
        }
        allProducts[index] = updatedProduct;
        LocalStorage.saveProducts(allProducts);
        emit(ProductLoaded(List.from(allProducts), true));
      }
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
