import 'package:ecommerce_dash_board/core/function/show_snack_bar.dart';
import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:ecommerce_dash_board/features/orders/data/models/status_style_model/status_style_model.dart';
import 'package:ecommerce_dash_board/features/orders/domain/entities/order_entity/order_entity.dart';
import 'package:ecommerce_dash_board/features/orders/domain/entities/order_status_entity/order_status_entity.dart';
import 'package:ecommerce_dash_board/features/orders/presentation/cubits/change_order_status_cubit/change_order_status_cubit.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderStatusSelector extends StatelessWidget {
  const OrderStatusSelector({
    super.key,
    required this.currentStatus,
    required this.onStatusChanged,
    required this.orderEntity,
  });

  final String currentStatus;
  final ValueChanged<String> onStatusChanged;
  final OrderEntity orderEntity;

  static const List<String> statuses = [
    "تم قبول الطلب",
    "تم شحنه",
    "في الطريق",
    "تم التسليم",
  ];

  @override
  Widget build(BuildContext context) {
    final style = getStatusStyle(status: currentStatus, context: context);
    return PopupMenuButton<String>(
      onSelected: onStatusChanged,
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: context.colorScheme.surfaceContainerLowest,
      elevation: 4,
      itemBuilder: (context) {
        return statuses.map((status) {
          final itemStyle = getStatusStyle(status: status, context: context);
          final isDone = isStatusCompleted(status: status);
          final isSelected = (status == currentStatus);
          return PopupMenuItem<String>(
            onTap: () {
              if (status == "تم قبول الطلب") {
                _handleAcceptOrderState(
                  context: context,
                  orderEntity: orderEntity,
                  orderStatus: orderEntity.orderStatusEntity,
                );
              } else if (status == "تم شحنه") {
                _handleShippedOrder(
                  context: context,
                  orderEntity: orderEntity,
                  orderStatus: orderEntity.orderStatusEntity,
                );
              } else if (status == "في الطريق") {
                _handleOutOfDeliveryOrder(
                  context: context,
                  orderEntity: orderEntity,
                  orderStatus: orderEntity.orderStatusEntity,
                );
              } else if (status == "تم التسليم") {
                _handelDeliverdOrder(
                  context: context,
                  orderEntity: orderEntity,
                  orderStatus: orderEntity.orderStatusEntity,
                );
              }
            },
            value: status,
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: itemStyle.dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  _localizedStatus(status),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: context.colorScheme.onSurface,
                  ),
                ),
                if (isDone)
                  Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: itemStyle.dotColor,
                  ),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: style.backgroundColor,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: style.borderColor, width: 1.2),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: style.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                LocaleKeys.orders_status_current.tr(
                  namedArgs: {'status': _localizedStatus(currentStatus)},
                ),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: style.textColor,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: style.textColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handelDeliverdOrder({
    required OrderStatusEntity orderStatus,
    required BuildContext context,
    required OrderEntity orderEntity,
  }) {
    if (orderStatus.acceptOrder == true &&
        orderStatus.orderShipped == true &&
        orderStatus.outOfDelivery == true &&
        orderStatus.orderDelivered != true) {
      context.read<ChangeOrderStatusCubit>().deliverdOrder(
        orderEntity: orderEntity,
      );
    } else if (orderStatus.orderDelivered == true) {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_alreadyProcessed.tr(),
      );
    } else {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_completePrevious.tr(),
      );
    }
  }

  void _handleOutOfDeliveryOrder({
    required OrderStatusEntity orderStatus,
    required BuildContext context,
    required OrderEntity orderEntity,
  }) {
    if (orderStatus.acceptOrder == true &&
        orderStatus.orderShipped == true &&
        orderStatus.outOfDelivery != true) {
      context.read<ChangeOrderStatusCubit>().outOfDelivery(
        orderEntity: orderEntity,
      );
    } else if (orderStatus.outOfDelivery == true) {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_alreadyProcessed.tr(),
      );
    } else {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_completePrevious.tr(),
      );
    }
  }

  void _handleShippedOrder({
    required OrderStatusEntity orderStatus,
    required BuildContext context,
    required OrderEntity orderEntity,
  }) {
    if (orderStatus.acceptOrder == true && orderStatus.orderShipped != true) {
      context.read<ChangeOrderStatusCubit>().shippedOrder(
        orderEntity: orderEntity,
      );
    } else if (orderStatus.orderShipped == true) {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_alreadyProcessed.tr(),
      );
    } else {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_completePrevious.tr(),
      );
    }
  }

  void _handleAcceptOrderState({
    required BuildContext context,
    required OrderStatusEntity orderStatus,
    required OrderEntity orderEntity,
  }) {
    if (orderStatus.acceptOrder != true) {
      context.read<ChangeOrderStatusCubit>().acceptOrder(
        orderEntity: orderEntity,
      );
    } else if (orderStatus.acceptOrder == true) {
      showSnackBar(
        context,
        message: LocaleKeys.orders_messages_alreadyProcessed.tr(),
      );
    }
  }

  StatusStyleModel getStatusStyle({
    required String status,
    required BuildContext context,
  }) {
    switch (status) {
      case "تم قبول الطلب":
        return StatusStyleModel(
          backgroundColor: context.colors.shipped.surface,
          borderColor: context.colors.shipped.border,
          dotColor: context.colors.shipped.base,
          textColor: context.colors.shipped.text,
        );
      case "تم شحنه":
        return StatusStyleModel(
          backgroundColor: context.colors.notification.surface,
          borderColor: context.colors.notification.border,
          dotColor: context.colors.notification.base,
          textColor: context.colors.notification.text,
        );
      case "في الطريق":
        return StatusStyleModel(
          backgroundColor: context.colors.pending.surface,
          borderColor: context.colors.pending.border,
          dotColor: context.colors.pending.base,
          textColor: context.colors.pending.text,
        );
      case "تم التسليم":
        return StatusStyleModel(
          backgroundColor: context.colors.delivered.surface,
          borderColor: context.colors.delivered.border,
          dotColor: context.colors.delivered.base,
          textColor: context.colors.delivered.text,
        );
      default:
        return StatusStyleModel(
          backgroundColor: context.colors.pending.surface,
          borderColor: context.colors.pending.border,
          dotColor: context.colors.pending.base,
          textColor: context.colors.pending.text,
        );
    }
  }

  String _localizedStatus(String status) {
    switch (status) {
      case "تم قبول الطلب":
        return LocaleKeys.orders_status_accepted.tr();
      case "تم شحنه":
        return LocaleKeys.orders_status_shipped.tr();
      case "في الطريق":
        return LocaleKeys.orders_status_outForDelivery.tr();
      case "تم التسليم":
        return LocaleKeys.orders_status_delivered.tr();
      default:
        return LocaleKeys.orders_status_pending.tr();
    }
  }

  bool isStatusCompleted({required String status}) {
    switch (status) {
      case "تم قبول الطلب":
        return orderEntity.orderStatusEntity.acceptOrder;
      case "تم شحنه":
        return orderEntity.orderStatusEntity.orderShipped;
      case "في الطريق":
        return orderEntity.orderStatusEntity.outOfDelivery;
      case "تم التسليم":
        return orderEntity.orderStatusEntity.orderDelivered;
      default:
        return false;
    }
  }
}
