import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_dash_board/generated/locale_keys.g.dart';

class SwitchCard extends StatefulWidget {
  const SwitchCard({super.key, required this.onChange});
  final Function(bool) onChange;
  @override
  State<SwitchCard> createState() => _SwitchCardState();
}

class _SwitchCardState extends State<SwitchCard> {
  bool switchValue = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: context.colorScheme.primaryContainer),
        color: context.colors.primarySurface,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocaleKeys.addProduct_organic.tr(),
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  LocaleKeys.addProduct_organicDescription.tr(),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          Switch(
            activeTrackColor: context.colorScheme.primary,
            inactiveTrackColor: context.colorScheme.surface,
            value: switchValue,
            onChanged: (value) {
              switchValue = !switchValue;
              widget.onChange(switchValue);
              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}
