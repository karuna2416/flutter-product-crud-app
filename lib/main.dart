import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:karuna_task/repository/product_repo.dart';
import 'package:karuna_task/screens/add_edit_product_screen.dart';
import 'package:karuna_task/screens/product_screen.dart';
import 'cubit/product_cubit.dart';
import 'services/api_service.dart';
import 'storage/local_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage.init();
  final repo = ProductRepository(ApiService());

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ProductCubit>(
          create: (_) => ProductCubit(repo)..fetchProducts(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {'/add': (_) => const AddEditProductScreen()},
      home: ProductListScreen(),
    );
  }
}
