enum PaymentProvider { stripe, none }

enum PaymentStatus { pending, paid }

class PaymentDetailsEntity {
  final PaymentProvider? provider;
  final String? method;
  final PaymentStatus? status;
  final String? transactionId;
  final String? currency;
  final DateTime? paidAt;

  PaymentDetailsEntity({
    required this.provider,
    required this.method,
    required this.status,
    required this.transactionId,
    required this.currency,
    required this.paidAt,
  });
}
