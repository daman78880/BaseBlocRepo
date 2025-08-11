import 'package:bloc_demo_project/core/common_widgets/button_bouncing_effect.dart'
    show ButtonBouncingEffect;
import 'package:bloc_demo_project/core/constants/common_enums.dart'
    show ListGetType;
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
  bool _isLoadingMore = false;
  bool _isFetching = false;
  bool _isMaxReached = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isFetching || _isLoadingMore || _isMaxReached) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _isFetching = true;
      context.read<ProductsListBloc>().add(
        ProductsListEvent.getList(listGetState: ListGetType.isFromPagination),
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        _isFetching = false;
      });
    }
  }

  @override
  void dispose() {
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
        actions: [
          ButtonBouncingEffect(
            onTap: () => context.pushNamed(RouteNames.productCreate),
            child: Container(
              padding: EdgeInsets.only(right: 16.w),
              child: CircleAvatar(
                radius: 18.w, // controls size
                backgroundColor: colorScheme.primary,
                child: Icon(
                  Icons.add,
                  size: 25.w,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ProductsListBloc, ProductsListState>(
              listener: (context, state) {
                state.whenOrNull(
                  loading: (isLoading) {
                    if (isLoading) {
                      context.loaderOverlay.show();
                    } else {
                      context.loaderOverlay.hide();
                    }
                  },
                  loadingMore: (isLoadingMore) {
                    _isLoadingMore = isLoadingMore;
                  },
                  success: (products, listGetType, maxReached) {
                    _isMaxReached = maxReached;
                    if (listGetType == ListGetType.isFromPagination) {
                      _isLoadingMore = false;
                    }
                  },
                  failure: (_) {
                    _isLoadingMore = false;
                  },
                );
              },
              builder: (context, state) {
                return state.when(
                  initial:
                      () => const Center(child: CircularProgressIndicator()),
                  loading:
                      (isLoading) =>
                          const Center(child: CircularProgressIndicator()),
                  loadingMore:
                      (isLoadingMore) =>
                          const Center(child: CircularProgressIndicator()),
                  success: (products, listGetType, maxReached) {
                    _isMaxReached = maxReached;
                    print('========== products: ${products.length}');
                    if (products.isEmpty) {
                      return const Center(child: Text("No products found"));
                    }
                    return ListView.separated(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: products.length + (_isLoadingMore ? 1 : 0),
                      separatorBuilder: (_, __) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        if (_isLoadingMore && index == products.length) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        final product = products[index];
                        return ListItem(
                          onClickOnSelection: () {
                            context.read<ProductsListBloc>().add(
                              ProductsListEvent.selectProduct(index: index),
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
                    );
                  },
                  failure:
                      (error) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Error: $error"),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                context.read<ProductsListBloc>().add(
                                  ProductsListEvent.getList(
                                    listGetState: ListGetType.isFromStart,
                                  ),
                                );
                              },
                              child: const Text("Retry"),
                            ),
                          ],
                        ),
                      ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: colorScheme.primary,
        child: Icon(Icons.add, color: colorScheme.onPrimary),
      ),
    );
  }
}
