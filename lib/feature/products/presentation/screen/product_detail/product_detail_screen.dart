import 'package:bloc_demo_project/feature/products/domain/entities/products_list_local.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/product_detail_bloc/product_detail_bloc.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/product_detail_bloc/event/product_detail_event.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/product_detail_bloc/state/product_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductListLocal product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Load product detail
    if (widget.product.id != null) {
      context.read<ProductDetailBloc>().add(
        ProductDetailEvent.getProductDetail(id: widget.product.id!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title ?? 'Product Detail'),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductDetailBloc, ProductDetailState>(
        bloc: context.read<ProductDetailBloc>(),
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading:
                (isLoading) => const Center(child: CircularProgressIndicator()),
            success:
                (product) => _buildProductDetail(product as ProductListLocal),
            failure:
                (error) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Error: $error'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          if (widget.product.id != null) {
                            context.read<ProductDetailBloc>().add(
                              ProductDetailEvent.getProductDetail(
                                id: widget.product.id!,
                              ),
                            );
                          }
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
          );
        },
      ),
    );
  }

  Widget _buildProductDetail(ProductListLocal product) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (product.images != null && product.images!.isNotEmpty)
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: NetworkImage(product.images!.first),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(
            product.title ?? 'No Name',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          if (product.description != null) ...[
            Text(
              'Description:',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(product.description!),
            const SizedBox(height: 16),
          ],
          if (product.price != null) ...[
            Text(
              'Price: \$${product.price}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
