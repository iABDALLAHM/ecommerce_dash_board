import 'package:ecommerce_dash_board/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class StateCard extends StatelessWidget {
  const StateCard({
    super.key,
    required this.borderColor,
    required this.cardColor,
    required this.title,
    required this.stateIcon,
    required this.iconBackgroundColor,
    required this.subTitle,
    required this.onTap,
  });
  final Color borderColor, cardColor, iconBackgroundColor;
  final String title, subTitle;
  final Widget stateIcon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.all(10),
        decoration: ShapeDecoration(
          color: cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: borderColor, width: 1.5),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    maxLines: 2,
                    title,
                    style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: ShapeDecoration(
                    color: iconBackgroundColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: stateIcon,
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              maxLines: 1,
              subTitle.length > 2 ? "99+" : subTitle,
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: context.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
