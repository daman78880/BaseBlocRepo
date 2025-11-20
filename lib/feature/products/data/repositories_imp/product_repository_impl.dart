import 'dart:developer' show log;

import 'package:bloc_demo_project/core/network/api_result.dart' show Failure;
import 'package:bloc_demo_project/feature/products/data/data_sources/product_cache_data_source.dart';
import 'package:bloc_demo_project/feature/products/data/data_sources/product_local_data_source.dart';
import 'package:bloc_demo_project/feature/products/data/data_sources/product_remote_data_source.dart'
    show ProductsRemoteDataSource;
import 'package:bloc_demo_project/feature/products/domain/entities/product_list_local.dart'
    show ProductListLocal;
import 'package:bloc_demo_project/feature/products/domain/repositories/product_repository.dart'
    show ProductsRepository;
import 'package:fpdart/fpdart.dart' show Either, Left, Right;

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource productsRemoteDataSource;
  final ProductLocalDataSource _localDataSource;
  final ProductCacheDataSource _cacheDataSource;
  ProductsRepositoryImpl(
    this.productsRemoteDataSource,
    this._localDataSource,
    this._cacheDataSource,
  );

  @override
  Future<Either<Failure, List<ProductListLocal>>> getProducts({
    required Map<String, dynamic>? queryParams,
    required String? pathParams,
  }) async {
    try {
      final remoteSource = await productsRemoteDataSource.getProducts(
        queryParams: queryParams,
        pathParams: pathParams,
      );

      return Right(
        remoteSource.map((e) {
          final local = ProductListLocal.fromJson(e.toJson());
          // Ensure productId aligns with remote id for local lookups
          local.productId = e.id;
          local.lastUpdated = DateTime.now();
          return local;
        }).toList(),
      );

      int? limit;
      int? offset;
      try {
        if (queryParams != null) {
          final l = queryParams['limit'];
          final o = queryParams['offset'];
          limit = l is int ? l : int.tryParse(l?.toString() ?? '');
          offset = o is int ? o : int.tryParse(o?.toString() ?? '');
        }
      } catch (_) {}

      // For pagination requests, bypass cache/local to avoid duplicate merges
      final isPagination = (offset != null && offset > 0);
      if (!isPagination) {
        // 1) Try cache first if valid for initial load
        try {
          final isCacheStillValid = await _cacheDataSource.isCacheValid();
          if (isCacheStillValid) {
            final cached = await _cacheDataSource.getCachedProducts();
            if (cached != null && cached.isNotEmpty) {
              final unique = _deduplicateByProductId(cached);
              final sliced = _applyPaging(unique, limit: limit, offset: offset);
              return Right(sliced);
            }
          }
        } catch (_) {
          // Ignore cache errors and proceed
        }

        // 2) Fallback to local storage (offline support)
        try {
          final localItems = await _localDataSource.getProducts();
          if (localItems.isNotEmpty) {
            final unique = _deduplicateByProductId(localItems);
            final sliced = _applyPaging(unique, limit: limit, offset: offset);
            return Right(sliced);
          }
        } catch (_) {
          // Ignore local read errors and proceed to remote
        }
      }

      // 3) Fetch from remote
      final remote = await productsRemoteDataSource.getProducts(
        queryParams: queryParams,
        pathParams: pathParams,
      );

      // Map remote model -> local entity with proper field alignment
      final now = DateTime.now();
      final mapped =
          remote.map((e) {
            final local = ProductListLocal.fromJson(e.toJson());
            // Ensure productId aligns with remote id for local lookups
            local.productId = e.id;
            local.lastUpdated = now;
            return local;
          }).toList();

      // Persist to local and cache (best-effort)
      try {
        await _localDataSource.saveProducts(mapped);
      } catch (_) {}
      try {
        // Merge with existing cache to maintain a union of unique products
        final existing = await _cacheDataSource.getCachedProducts();
        if (existing != null && existing.isNotEmpty) {
          final merged = _mergeUniqueByProductId(existing, mapped);
          await _cacheDataSource.cacheProducts(merged);
        } else {
          await _cacheDataSource.cacheProducts(mapped);
        }
      } catch (_) {}

      final sliced = _applyPaging(mapped, limit: limit, offset: offset);
      return Right(sliced);
    } catch (e) {
      log('==========e: $e');
      if (e is Failure) {
        return Left(e);
      }
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductListLocal>> getProductDetail({
    required int id,
  }) async {
    try {
      // 1) Try local first for quick detail view
      try {
        final local = await _localDataSource.getProductById(id);
        if (local != null) {
          return Right(local);
        }
      } catch (_) {}

      // 2) Fallback to remote
      final remote = await productsRemoteDataSource.getProductDetail(id: id);
      final now = DateTime.now();
      final mapped =
          ProductListLocal.fromJson(remote.toJson())
            ..productId = remote.id
            ..lastUpdated = now;

      // Persist detail best-effort
      try {
        await _localDataSource.saveProduct(mapped);
      } catch (_) {}

      return Right(mapped);
    } catch (e) {
      log('==========e: $e');
      if (e is Failure) {
        return Left(e);
      }
      return Left(Failure(e.toString()));
    }
  }

  // Applies pagination to a list in-memory to respect limit/offset when using
  // cache or local storage
  List<ProductListLocal> _applyPaging(
    List<ProductListLocal> items, {
    int? limit,
    int? offset,
  }) {
    if ((limit == null || limit <= 0) && (offset == null || offset <= 0)) {
      return items;
    }
    final safeOffset = (offset ?? 0).clamp(0, items.length);
    final end =
        limit == null
            ? items.length
            : (safeOffset + limit).clamp(0, items.length);
    return items.sublist(safeOffset, end);
  }

  // Remove duplicates by productId (or fallback id), preserving first occurrence
  List<ProductListLocal> _deduplicateByProductId(List<ProductListLocal> items) {
    final seenKeys = <String>{};
    final result = <ProductListLocal>[];
    for (final item in items) {
      final key = (item.productId ?? item.id).toString();
      if (!seenKeys.contains(key)) {
        seenKeys.add(key);
        result.add(item);
      }
    }
    return result;
  }

  // Merge two lists uniquely by productId (or id). Incoming overwrites base duplicates.
  List<ProductListLocal> _mergeUniqueByProductId(
    List<ProductListLocal> base,
    List<ProductListLocal> incoming,
  ) {
    final map = <String, ProductListLocal>{};
    for (final item in base) {
      final key = (item.productId ?? item.id).toString();
      map[key] = item;
    }
    for (final item in incoming) {
      final key = (item.productId ?? item.id).toString();
      map[key] = item;
    }
    return map.values.toList();
  }
}
