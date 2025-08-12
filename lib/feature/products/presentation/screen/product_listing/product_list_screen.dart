import 'dart:async' show Timer;

import 'package:bloc_demo_project/core/common_widgets/button_bouncing_effect.dart'
    show ButtonBouncingEffect;
import 'package:bloc_demo_project/core/constants/common_enums.dart'
    show ListGetType, LoadingStatus;
import 'package:bloc_demo_project/core/routes/routes.dart' show RouteNames;
import 'package:bloc_demo_project/feature/login/domain/entities/user.dart'
    show User;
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
      final isMaxReached = currentState.maybeWhen(
        success:
            (
              products,
              listGetState,
              status,
              currentPage,
              hasReachedMax,
              paginationErrorMsg,
            ) => hasReachedMax,
        orElse: () => false,
      );

      final isLoadingMore = currentState.maybeWhen(
        success:
            (
              products,
              listGetState,
              status,
              currentPage,
              hasReachedMax,
              paginationErrorMsg,
            ) => status == LoadingStatus.loadingMore,
        orElse: () => false,
      );
      if (_isFetching || isLoadingMore || isMaxReached) return;
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 ||
          isFromClick) {
        _isFetching = true;
        context.read<ProductsListBloc>().add(
          ProductsListEvent.getList(listGetState: ListGetType.isFromPagination),
        );
        _fetchTimer?.cancel();
        _fetchTimer = Timer(const Duration(milliseconds: 300), () {
          _isFetching = false;
        });
      }
    } catch (e) {
      print('Error: $e');
    }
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
              buildWhen: (previous, current) {
                // Only rebuild if we're not in a loading state
                // return current is ProductsListSuccess ||
                //     current is ProductsListInitial ||
                //     current is ProductsListFailure;
                return true;
              },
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
                    if (state is ProductsListSuccess) {
                      final products = state.products;
                      if (state.status == LoadingStatus.loading) {
                        return Center(child: Text("Loading products..."));
                      } else {
                        bool needToAddExtraIndex =
                            ((state.status == LoadingStatus.loadingMore) ||
                                state.status == LoadingStatus.failure);
                        return RefreshIndicator(
                          onRefresh: () async {
                            context.read<ProductsListBloc>().add(
                              ProductsListEvent.getList(
                                listGetState: ListGetType.isFromStart,
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Expanded(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  key: const PageStorageKey('products_list'),
                                  controller: _scrollController,
                                  padding: EdgeInsets.only(
                                    left: 16.w,
                                    right: 16.w,
                                    top: 16.h,
                                    bottom: 30.h,
                                  ),
                                  itemCount:
                                      products.length +
                                      (needToAddExtraIndex ? 1 : 0),
                                  separatorBuilder:
                                      (_, __) => const SizedBox(height: 16),
                                  itemBuilder: (context, index) {
                                    if (index == products.length) {
                                      if (state.status ==
                                          LoadingStatus.loadingMore) {
                                        return const Center(
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 16,
                                            ),
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      } else {
                                        return RetryWidget(
                                          fromPagination: true,
                                          error: state.paginationErrorMsg ?? '',
                                          onRetry: () {
                                            _onScroll();
                                          },
                                        );
                                      }
                                    }
                                    final product = products[index];
                                    return ListItem(
                                      onClickOnSelection: () {
                                        context.read<ProductsListBloc>().add(
                                          ProductsListEvent.selectProduct(
                                            index: index,
                                          ),
                                        );
                                      },
                                      onClickViewDetail: () {
                                        context.pushNamed(
                                          RouteNames.productDetail,
                                          extra: product,
                                        );
                                      },
                                      index: index,
                                      product: product,
                                      textTheme: textTheme,
                                      colorScheme: colorScheme,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                    } else {
                      return const SizedBox.shrink();
                    }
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
}
