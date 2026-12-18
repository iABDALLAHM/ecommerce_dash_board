import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/orders/domain/entities/cart_item_entity/cart_item_entity.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderDetailsCard extends StatelessWidget {
  const OrderDetailsCard({super.key, required this.cartItemEntity});
  final CartItemEntity cartItemEntity;
  @override
  Widget build(BuildContext context) {
    final productNames = cartItemEntity.productEntity.productName;
    final productName = context.locale.languageCode == "ar"
        ? productNames["productName_ar"]
        : productNames["productName_en"] ?? productNames["productName_ar"];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: context.colors.pending.surface,
        border: Border.all(color: context.colors.pending.border, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: context.colors.pending.border,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: cartItemEntity.productEntity.productImage,
                fit: BoxFit.cover,
                width: 40,
                height: 40,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: context.colorScheme.primary,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.broken_image_outlined,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${LocaleKeys.orders_product_code.tr()}: ",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: context.colors.textHint),
                        ),
                        TextSpan(
                          text: cartItemEntity.productEntity.productCode,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${LocaleKeys.orders_product_name.tr()}: ",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: context.colors.textHint),
                        ),
                        TextSpan(
                          text: productName,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${LocaleKeys.orders_product_price.tr()}: ",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: context.colors.textHint),
                        ),
                        TextSpan(
                          text: cartItemEntity.productEntity.productPrice
                              .toString(),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${LocaleKeys.orders_product_quantity.tr()}: ",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: context.colors.textHint),
                        ),
                        TextSpan(
                          text: cartItemEntity.quantity.toString(),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ListOfOrders extends StatelessWidget {
  const ListOfOrders({super.key, required this.items});
  final List<CartItemEntity> items;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        items.length,
        (index) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: OrderDetailsCard(cartItemEntity: items[index]),
        ),
      ),
    );
  }
}
