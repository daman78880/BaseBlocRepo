import 'package:bloc_demo_project/core/common_widgets/button_bouncing_effect.dart';
import 'package:bloc_demo_project/core/common_widgets/common_image_loader.dart'
    show CommonImageAsset, CommonImageLoader, CommonImageType;
import 'package:bloc_demo_project/feature/products/domain/entities/products_list_local.dart'
    show ProductListLocal;
import 'package:flutter/material.dart'
    show Card, ColorScheme, IconButton, Icons, ListTile, TextTheme;
import 'package:flutter/widgets.dart';

class ListItem extends StatelessWidget {
  final VoidCallback onClickOnSelection;
  final VoidCallback onClickViewDetail;
  final int index;
  final ProductListLocal product;
  final TextTheme textTheme;
  final ColorScheme colorScheme;
  const ListItem({
    super.key,
    required this.onClickOnSelection,
    required this.onClickViewDetail,
    required this.index,
    required this.product,
    required this.textTheme,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonBouncingEffect(
      onTap: onClickViewDetail,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child:
                product.images?.isNotEmpty ?? false
                    ? CommonImageLoader(
                      asset: CommonImageAsset(
                        path: product.images!.first,
                        type: CommonImageType.network,
                      ),
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    )
                    : Container(
                      width: 64,
                      height: 64,
                      color: colorScheme.surface,
                    ),
          ),
          title: Text(
            product.title ?? '',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                'Category: ${product.category?.name}',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${product.price}',
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.secondary,
                ),
              ),
            ],
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.arrow_forward_ios, color: colorScheme.outline),
              IconButton(
                onPressed: () {
                  onClickOnSelection.call();
                },
                icon: Icon(
                  product.isSelected == true
                      ? Icons.check_box
                      : Icons.check_box_outline_blank,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
