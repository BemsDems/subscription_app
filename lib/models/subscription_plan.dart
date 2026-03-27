enum PlanPeriod { monthly, yearly }

class SubscriptionPlan {
  final String id;
  final String title;
  final String price;
  final String priceSubtitle;
  final PlanPeriod period;
  final String? discountBadge;

  const SubscriptionPlan({
    required this.id,
    required this.title,
    required this.price,
    required this.priceSubtitle,
    required this.period,
    this.discountBadge,
  });
}
