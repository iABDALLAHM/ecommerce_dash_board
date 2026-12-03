import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/orders/domain/entities/shipping_address_entity/shipping_address_entity.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AddressDetails extends StatelessWidget {
  const AddressDetails({super.key, required this.shippingAddressEntity});
  final ShippingAddressEntity shippingAddressEntity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: context.colors.shipped.surface,
        border: Border.all(color: context.colors.shipped.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.location_on_rounded,
                color: context.colors.shipped.text,
              ),
              const SizedBox(width: 5),
              Text(
                LocaleKeys.orders_address_title.tr(),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: context.colors.shipped.text,
                ),
              ),
            ],
          ),
          Divider(
            color: context.colors.shipped.border,
            indent: 10,
            endIndent: 10,
          ),
          const SizedBox(height: 5),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "${LocaleKeys.orders_address_address.tr()}: ",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                TextSpan(
                  text: shippingAddressEntity.address,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.colors.textBody,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 5),

          Wrap(
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${LocaleKeys.orders_address_apartment.tr()}: ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextSpan(
                      text: shippingAddressEntity.addressDetails,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${LocaleKeys.orders_address_city.tr()}: ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextSpan(
                      text: shippingAddressEntity.city,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Divider(
            color: context.colors.shipped.border,
            indent: 10,
            endIndent: 10,
          ),
          Wrap(
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${LocaleKeys.orders_address_recipient.tr()}: ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextSpan(
                      text: shippingAddressEntity.name,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: context.colors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "${LocaleKeys.orders_address_phone.tr()}: ",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    TextSpan(
                      text: shippingAddressEntity.phone,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: context.colors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
