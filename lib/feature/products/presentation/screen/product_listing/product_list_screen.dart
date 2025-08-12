import 'dart:async' show Timer;

import 'package:bloc_demo_project/core/common_widgets/button_bouncing_effect.dart'
    show ButtonBouncingEffect;
import 'package:bloc_demo_project/core/constants/common_enums.dart'
    show ListGetType, LoadingStatus;
import 'package:bloc_demo_project/core/routes/routes.dart' show RouteNames;
import 'package:bloc_demo_project/feature/login/domain/entities/user.dart'
    show User;
import 'package:bloc_demo_project/feature/products/domain/entities/product_list_local.dart'
    show ProductListLocal;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/products_list_bloc.dart'
    show ProductsListBloc;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/event/products_list_event.dart'
    show ProductsListEvent;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/state/products_list_state.dart';
import 'package:bloc_demo_project/feature/products/presentation/screen/product_listing/widgets/list_item.dart'
    show ListItem;
import 'package:bloc_demo_project/feature/products/presentation/screen/product_listing/widgets/retry_widget.dart'
    show RetryWidget;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class ProductListScreen extends StatefulWidget {
  final User user;
  const ProductListScreen({super.key, required this.user});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isFetching = false;
  Timer? _fetchTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll({bool isFromClick = false}) {
    try {
      final currentState = context.read<ProductsListBloc>().state;
      final paginationState = _extractPaginationState(currentState);
      if (paginationState == null) return;

      if (_shouldTriggerPagination(paginationState, isFromClick)) {
        _triggerPagination();
      }
    } catch (e) {
      print('Error in scroll listener: $e');
    }
  }

  // Extract pagination state safely
  _PaginationState? _extractPaginationState(dynamic state) {
    if (state is ProductsListSuccess) {
      return _PaginationState(
        hasReachedMax: state.hasReachedMax,
        isLoading: state.status == LoadingStatus.loadingMore,
        productsCount: state.products.length,
      );
    }
    return null;
  }

  // Check if pagination should be triggered
  bool _shouldTriggerPagination(
    _PaginationState paginationState,
    bool isFromClick,
  ) {
    if (_isFetching ||
        paginationState.isLoading ||
        paginationState.hasReachedMax) {
      return false;
    }

    if (isFromClick) return true;

    return _scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200;
  }

  // Trigger pagination request
  void _triggerPagination() {
    _isFetching = true;

    context.read<ProductsListBloc>().add(
      ProductsListEvent.getList(listGetState: ListGetType.isFromPagination),
    );

    _fetchTimer?.cancel();
    _fetchTimer = Timer(const Duration(milliseconds: 300), () {
      _isFetching = false;
    });
  }

  @override
  void dispose() {
    _fetchTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ProductsListBloc, ProductsListState>(
              listener: (context, state) {},
              buildWhen: (previous, current) => true,
              builder: (context, state) {
                return state.maybeWhen(
                  success: (
                    products,
                    listGetState,
                    status,
                    currentPage,
                    hasReachedMax,
                    paginationErrorMsg,
                  ) {
                    return _buildSuccessState(
                      products: products,
                      status: status,
                      hasReachedMax: hasReachedMax,
                      paginationErrorMsg: paginationErrorMsg,
                      textTheme: textTheme,
                      colorScheme: colorScheme,
                    );
                  },
                  failure: (error) {
                    return RetryWidget(
                      error: error,
                      onRetry: () {
                        context.read<ProductsListBloc>().add(
                          ProductsListEvent.getList(
                            listGetState: ListGetType.isFromStart,
                          ),
                        );
                      },
                    );
                  },
                  initial: () => const SizedBox.shrink(),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(RouteNames.productCreate),
        backgroundColor: colorScheme.primary,
        child: Icon(Icons.add, color: colorScheme.onPrimary),
      ),
    );
  }

  // Extract success state building
  Widget _buildSuccessState({
    required List<ProductListLocal> products,
    required LoadingStatus status,
    required bool hasReachedMax,
    String? paginationErrorMsg,
    required TextTheme textTheme,
    required ColorScheme colorScheme,
  }) {
    if (status == LoadingStatus.loading) {
      return const Center(child: Text("Loading products..."));
    }

    final needToAddExtraIndex =
        status == LoadingStatus.loadingMore || status == LoadingStatus.failure;

    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: _buildProductList(
        products: products,
        needToAddExtraIndex: needToAddExtraIndex,
        status: status,
        paginationErrorMsg: paginationErrorMsg,
        textTheme: textTheme,
        colorScheme: colorScheme,
      ),
    );
  }

  // Extract product list building
  Widget _buildProductList({
    required List<ProductListLocal> products,
    required bool needToAddExtraIndex,
    required LoadingStatus status,
    String? paginationErrorMsg,
    required TextTheme textTheme,
    required ColorScheme colorScheme,
  }) {
    return ListView.separated(
      shrinkWrap: true,
      key: const PageStorageKey('products_list'),
      controller: _scrollController,
      padding: EdgeInsets.only(
        left: 16.w,
        right: 16.w,
        top: 16.h,
        bottom: 30.h,
      ),
      itemCount: products.length + (needToAddExtraIndex ? 1 : 0),
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index == products.length) {
          return _buildPaginationIndicator(status, paginationErrorMsg);
        }

        return _buildProductItem(
          product: products[index],
          index: index,
          textTheme: textTheme,
          colorScheme: colorScheme,
        );
      },
    );
  }

  // Extract pagination indicator
  Widget _buildPaginationIndicator(
    LoadingStatus status,
    String? paginationErrorMsg,
  ) {
    if (status == LoadingStatus.loadingMore) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: CircularProgressIndicator(),
        ),
      );
    } else if (status == LoadingStatus.failure) {
      return RetryWidget(
        fromPagination: true,
        error: paginationErrorMsg ?? '',
        onRetry: () => _onScroll(isFromClick: true),
      );
    }

    return const SizedBox.shrink();
  }

  // Extract product item building
  Widget _buildProductItem({
    required ProductListLocal product,
    required int index,
    required TextTheme textTheme,
    required ColorScheme colorScheme,
  }) {
    return ListItem(
      onClickOnSelection: () => _handleProductSelection(index),
      onClickViewDetail: () => _handleProductDetail(product),
      index: index,
      product: product,
      textTheme: textTheme,
      colorScheme: colorScheme,
    );
  }

  // Handle refresh
  Future<void> _handleRefresh() async {
    context.read<ProductsListBloc>().add(
      ProductsListEvent.getList(listGetState: ListGetType.isFromStart),
    );
  }

  // Handle product selection
  void _handleProductSelection(int index) {
    context.read<ProductsListBloc>().add(
      ProductsListEvent.selectProduct(index: index),
    );
  }

  // Handle product detail navigation
  void _handleProductDetail(ProductListLocal product) {
    context.pushNamed(RouteNames.productDetail, extra: product);
  }
}

// Helper class to hold pagination state
class _PaginationState {
  final bool hasReachedMax;
  final bool isLoading;
  final int productsCount;

  _PaginationState({
    required this.hasReachedMax,
    required this.isLoading,
    required this.productsCount,
  });
}
