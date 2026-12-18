import 'package:ecommerce_dash_board/core/function/get_specific_date.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/orders/domain/entities/order_and_user_entity/order_and_user_entity.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/widgets/address_details.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/widgets/order_details.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/widgets/order_details_card.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/widgets/order_status_selector.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/views/widgets/order_user_details.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class OrderCard extends StatefulWidget {
  const OrderCard({super.key, required this.orderAndUserEntity});
  final OrderAndUserEntity orderAndUserEntity;

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  bool seeMore = false;
  late String currentStatus;

  @override
  void initState() {
    currentStatus = widget.orderAndUserEntity.orderEntity.currentStatusText;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerLowest,
        border: Border.all(color: context.colorScheme.outlineVariant, width: 2),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
                Text(
                  LocaleKeys.orders_statusLabel.tr(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 5),
                // width < 390
                //     ? Align(
                //         alignment: AlignmentGeometry.centerRight,
                //         child: OrderStatusSelector(
                //           orderEntity: widget.orderAndUserEntity.orderEntity,
                //           currentStatus: currentStatus,
                //           onStatusChanged: (value) {
                //             currentStatus = value;
                //             setState(() {});
                //           },
                //         ),
                //       )
                //     : OrderStatusSelector(
                //         orderEntity: widget.orderAndUserEntity.orderEntity,
                //         currentStatus: currentStatus,
                //         onStatusChanged: (value) {
                //           currentStatus = value;
                //           setState(() {});
                //         },
                //       ),
                OrderStatusSelector(
                  orderEntity: widget.orderAndUserEntity.orderEntity,
                  currentStatus: currentStatus,
                  onStatusChanged: (value) {
                    currentStatus = value;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
          Divider(color: context.colorScheme.surfaceContainer),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.orders_userId.tr(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      widget.orderAndUserEntity.userEntity.uId,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: context.colors.textBody,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          OrderUserDetails(userEntity: widget.orderAndUserEntity.userEntity),
          const SizedBox(height: 18),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: OrderDetails(
                    title: LocaleKeys.orders_orderNumber.tr(),
                    subTitle: widget.orderAndUserEntity.orderEntity.orderNumber,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OrderDetails(
                    title: LocaleKeys.orders_totalPrice.tr(),
                    subTitle: LocaleKeys.orders_totalValue.tr(
                      namedArgs: {
                        'amount': widget
                            .orderAndUserEntity
                            .orderEntity
                            .totalPrice
                            .toInt()
                            .toString(),
                        'currency': LocaleKeys.orders_currency.tr(),
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: OrderDetails(
                    title: LocaleKeys.orders_cashPayment.tr(),
                    subTitle:
                        widget
                            .orderAndUserEntity
                            .orderEntity
                            .paymentDetailsEntity
                            .provider
                            ?.name ??
                        "",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OrderDetails(
                    title: LocaleKeys.orders_orderDate.tr(),
                    subTitle: getSpecificDate(
                      date: widget.orderAndUserEntity.orderEntity.date,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          seeMore == true
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AddressDetails(
                      shippingAddressEntity: widget
                          .orderAndUserEntity
                          .orderEntity
                          .shippingAddressEntity,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      LocaleKeys.orders_items.tr(),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ListOfOrders(
                      items: widget
                          .orderAndUserEntity
                          .orderEntity
                          .cartEntity
                          .items,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: context.colors.cancelled.border,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                          backgroundColor: context.colors.cancelled.surface,
                          foregroundColor: context.colors.cancelled.text,
                        ),
                        onPressed: () {
                          seeMore = false;
                          setState(() {});
                        },
                        label: Text(LocaleKeys.orders_seeLess.tr()),
                      ),
                    ),
                  ],
                )
              : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          color: context.colors.delivered.border,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                      backgroundColor: context.colors.delivered.surface,
                      foregroundColor: context.colors.delivered.text,
                    ),
                    onPressed: () {
                      seeMore = true;
                      setState(() {});
                    },
                    label: Text(LocaleKeys.orders_seeMore.tr()),
                  ),
                ),
        ],
      ),
    );
  }
}
