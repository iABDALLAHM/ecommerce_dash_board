import 'package:flutter/material.dart';

class StatusColorSet {
  const StatusColorSet({
    required this.base,
    required this.text,
    required this.surface,
    required this.border,
  });

  final Color base;
  final Color text;
  final Color surface;
  final Color border;

  static StatusColorSet lerp(StatusColorSet a, StatusColorSet b, double t) {
    return StatusColorSet(
      base: Color.lerp(a.base, b.base, t)!,
      text: Color.lerp(a.text, b.text, t)!,
      surface: Color.lerp(a.surface, b.surface, t)!,
      border: Color.lerp(a.border, b.border, t)!,
    );
  }
}

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primaryDark,
    required this.primaryLight,
    required this.primarySurface,
    required this.primaryBorder,
    required this.textBody,
    required this.textHint,
    required this.pending,
    required this.shipped,
    required this.delivered,
    required this.cancelled,
    required this.notification,
    required this.ordersIconBg,
    required this.featuredIconBg,
    required this.notificationsIconBg,
    required this.manageAdminsBg,
  });

  // 1.1 Brand Extras
  final Color primaryDark;
  final Color primaryLight;
  final Color primarySurface;
  final Color primaryBorder;

  // 1.3 Text Extras
  final Color textBody;
  final Color textHint;

  // 1.4 Status & Accent Sets
  final StatusColorSet pending;
  final StatusColorSet shipped;
  final StatusColorSet delivered;
  final StatusColorSet cancelled;
  final StatusColorSet notification;

  final Color ordersIconBg;
  final Color featuredIconBg;
  final Color notificationsIconBg;
  final Color manageAdminsBg;

  static const light = AppColors(
    primaryDark: Color(0xFF047857),
    primaryLight: Color(0xFF10B981),
    primarySurface: Color(0xFFECFDF5),
    primaryBorder: Color(0xFF6EE7B7),
    textBody: Color(0xFF334155),
    textHint: Color(0xFF94A3B8),
    pending: StatusColorSet(
      base: Color(0xFFF59E0B),
      text: Color(0xFF92400E),
      surface: Color(0xFFFFFBEB),
      border: Color(0xFFFCD34D),
    ),
    shipped: StatusColorSet(
      base: Color(0xFF3B82F6),
      text: Color(0xFF1D4ED8),
      surface: Color(0xFFEFF6FF),
      border: Color(0xFF93C5FD),
    ),
    delivered: StatusColorSet(
      base: Color(0xFF10B981),
      text: Color(0xFF065F46),
      surface: Color(0xFFECFDF5),
      border: Color(0xFF6EE7B7),
    ),
    cancelled: StatusColorSet(
      base: Color(0xFFF43F5E),
      text: Color(0xFFE11D48),
      surface: Color(0xFFFFF1F2),
      border: Color(0xFFFECDD3),
    ),
    notification: StatusColorSet(
      base: Color(0xFFA855F7),
      text: Color(0xFF7E22CE),
      surface: Color(0xFFFAF5FF),
      border: Color(0xFFD8B4FE),
    ),
    ordersIconBg: Color(0xFFDBEAFE),
    featuredIconBg: Color(0xFFFEF3C7),
    notificationsIconBg: Color(0xFFF3E8FF),
    manageAdminsBg: Color(0xffCCFBF1),
  );

  static final dark = AppColors(
    primaryDark: Color(0xFF047857),
    primaryLight: Color(0xFF34D399),
    primarySurface: Color(0xFF022C22),
    primaryBorder: Color(0x4D10B981),
    textBody: Color(0xFFCBD5E1),
    textHint: Color(0xFF64748B),
    pending: StatusColorSet(
      base: Color(0xFFFBBF24),
      text: Color(0xFFFCD34D),
      surface: Color(0x26F59E0B),
      border: Color(0x66F59E0B),
    ),
    shipped: StatusColorSet(
      base: Color(0xFF3B82F6),
      text: Color(0xFF60A5FA),
      surface: Color(0x263B82F6),
      border: Color(0x4D3B82F6),
    ),
    delivered: StatusColorSet(
      base: Color(0xFF10B981),
      text: Color(0xFF34D399),
      surface: Color(0x2610B981),
      border: Color(0x4D10B981),
    ),
    cancelled: StatusColorSet(
      base: Color(0xFFF43F5E),
      text: Color(0xFFFB7185),
      surface: Color(0x1AF43F5E),
      border: Color(0x4DF43F5E),
    ),
    notification: StatusColorSet(
      base: Color(0xFFA855F7),
      text: Color(0xFFC084FC),
      surface: Color(0x26A855F7),
      border: Color(0x4DA855F7),
    ),
    ordersIconBg: Color(0x263B82F6),
    featuredIconBg: Color(0x26F59E0B),
    notificationsIconBg: Color(0x26A855F7),
    manageAdminsBg: Color(0xff14B8A6).withValues(alpha: 0.15),
  );

  @override
  AppColors copyWith({
    Color? primaryDark,
    Color? primaryLight,
    Color? primarySurface,
    Color? primaryBorder,
    Color? textBody,
    Color? textHint,
    Color? ordersIconBg,
    Color? featuredIconBg,
    Color? notificationsIconBg,
    Color? manageAdminsBg,
    StatusColorSet? pending,
    StatusColorSet? shipped,
    StatusColorSet? delivered,
    StatusColorSet? cancelled,
    StatusColorSet? notification,
  }) {
    return AppColors(
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      primarySurface: primarySurface ?? this.primarySurface,
      primaryBorder: primaryBorder ?? this.primaryBorder,
      textBody: textBody ?? this.textBody,
      textHint: textHint ?? this.textHint,
      pending: pending ?? this.pending,
      shipped: shipped ?? this.shipped,
      delivered: delivered ?? this.delivered,
      cancelled: cancelled ?? this.cancelled,
      notification: notification ?? this.notification,
      ordersIconBg: ordersIconBg ?? this.ordersIconBg,
      featuredIconBg: featuredIconBg ?? this.featuredIconBg,
      notificationsIconBg: notificationsIconBg ?? this.notificationsIconBg,
      manageAdminsBg: manageAdminsBg ?? this.manageAdminsBg,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primarySurface: Color.lerp(primarySurface, other.primarySurface, t)!,
      primaryBorder: Color.lerp(primaryBorder, other.primaryBorder, t)!,
      textBody: Color.lerp(textBody, other.textBody, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      pending: StatusColorSet.lerp(pending, other.pending, t),
      shipped: StatusColorSet.lerp(shipped, other.shipped, t),
      delivered: StatusColorSet.lerp(delivered, other.delivered, t),
      cancelled: StatusColorSet.lerp(cancelled, other.cancelled, t),
      notification: StatusColorSet.lerp(notification, other.notification, t),
      ordersIconBg: Color.lerp(ordersIconBg, other.ordersIconBg, t)!,
      featuredIconBg: Color.lerp(featuredIconBg, other.featuredIconBg, t)!,
      notificationsIconBg: Color.lerp(
        notificationsIconBg,
        other.notificationsIconBg,
        t,
      )!,
      manageAdminsBg: Color.lerp(manageAdminsBg, other.manageAdminsBg, t)!,
    );
  }
}

extension ThemeShortcuts on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
