import 'package:isar/isar.dart';
import '../../domain/entities/product_list_local.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductListLocal>> getProducts();
  Future<ProductListLocal?> getProductById(int id);
  Future<void> saveProducts(List<ProductListLocal> products);
  Future<void> saveProduct(ProductListLocal product);
  Future<void> deleteProduct(int id);
  Future<void> clearAllProducts();
  Future<DateTime?> getLastUpdateTime();
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Isar isar;
  
  ProductLocalDataSourceImpl(this.isar);
  
  @override
  Future<List<ProductListLocal>> getProducts() async {
    return await isar.productListLocals
        .where()
        .sortByLastUpdatedDesc()
        .findAll();
  }
  
  @override
  Future<ProductListLocal?> getProductById(int id) async {
    return await isar.productListLocals
        .filter()
        .productIdEqualTo(id)
        .findFirst();
  }
  
  @override
  Future<void> saveProducts(List<ProductListLocal> products) async {
    await isar.writeTxn(() async {
      await isar.productListLocals.putAll(products);
    });
  }
  
  @override
  Future<void> saveProduct(ProductListLocal product) async {
    await isar.writeTxn(() async {
      await isar.productListLocals.put(product);
    });
  }
  
  @override
  Future<void> deleteProduct(int id) async {
    await isar.writeTxn(() async {
      await isar.productListLocals
          .filter()
          .productIdEqualTo(id)
          .deleteAll();
    });
  }
  
  @override
  Future<void> clearAllProducts() async {
    await isar.writeTxn(() async {
      await isar.productListLocals.clear();
    });
  }
  
  @override
  Future<DateTime?> getLastUpdateTime() async {
    final product = await isar.productListLocals
        .where()
        .sortByLastUpdatedDesc()
        .findFirst();
    return product?.lastUpdated;
  }
}