import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'dart:convert';
import 'dart:typed_data';
import '../../domain/entities/product_list_local.dart';

abstract class ProductCacheDataSource {
  Future<List<ProductListLocal>?> getCachedProducts();
  Future<void> cacheProducts(List<ProductListLocal> products);
  Future<void> clearCache();
  Future<bool> isCacheValid();
}

class ProductCacheDataSourceImpl implements ProductCacheDataSource {
  static const String _cacheKey = 'products_cache';
  static const Duration _cacheValidDuration = Duration(hours: 1);
  
  final DefaultCacheManager _cacheManager = DefaultCacheManager();
  
  @override
  Future<List<ProductListLocal>?> getCachedProducts() async {
    try {
      final file = await _cacheManager.getFileFromCache(_cacheKey);
      if (file != null) {
        final content = await file.file.readAsString();
        final jsonList = jsonDecode(content) as List;
        return jsonList
            .map((json) => ProductListLocal.fromJson(json))
            .toList();
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  
  @override
  Future<void> cacheProducts(List<ProductListLocal> products) async {
    try {
      final jsonList = products.map((p) => p.toJson()).toList();
      final content = jsonEncode(jsonList);
      final bytes = utf8.encode(content);
      
      await _cacheManager.putFile(
        _cacheKey,
        Uint8List.fromList(bytes),
        key: _cacheKey,
        maxAge: _cacheValidDuration,
      );
    } catch (e) {
      // Handle cache error
    }
  }
  
  @override
  Future<void> clearCache() async {
    await _cacheManager.removeFile(_cacheKey);
  }
  
  @override
  Future<bool> isCacheValid() async {
    final file = await _cacheManager.getFileFromCache(_cacheKey);
    if (file == null) return false;
    
    final age = DateTime.now().difference(file.validTill);
    return age < _cacheValidDuration;
  }
}