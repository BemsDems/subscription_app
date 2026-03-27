import 'package:flutter/material.dart';

import '../controller/subscription_controller.dart';
import '../core/theme.dart';
import '../models/subscription_plan.dart';
import '../widgets/plan_card.dart';
import 'home_screen.dart';

class PaywallScreen extends StatefulWidget {
  final SubscriptionController controller;

  const PaywallScreen({super.key, required this.controller});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  final List<SubscriptionPlan> _plans = [
    SubscriptionPlan(
      id: 'monthly',
      title: 'Месяц',
      price: '299 ₽',
      priceSubtitle: 'в месяц',
      period: PlanPeriod.monthly,
      discountBadge: null,
    ),
    SubscriptionPlan(
      id: 'yearly',
      title: 'Год',
      price: '1 990 ₽',
      priceSubtitle: 'в год · 166 ₽ / мес',
      period: PlanPeriod.yearly,
      discountBadge: 'Скидка 44%',
    ),
  ];

  late SubscriptionPlan _selectedPlan = _plans.last;
  bool _isLoading = false;

  void _onContinue() {
    setState(() => _isLoading = true);
    widget.controller.purchase(_selectedPlan).then((_) {
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(controller: widget.controller),
        ),
        (_) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),


              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colors.primary, colors.accent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: colors.primary.withOpacity(0.35),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Выберите план',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Получите полный доступ ко всем функциям',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: colors.muted),
                ),
              ),
              const SizedBox(height: 40),


              ..._plans.map(
                (plan) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: PlanCard(
                    plan: plan,
                    isSelected: _selectedPlan.id == plan.id,
                    onTap: () => setState(() => _selectedPlan = plan),
                  ),
                ),
              ),

              const SizedBox(height: 16),


              _FeatureRow(
                  icon: Icons.check_circle_outline,
                  label: 'Полный доступ к контенту',
                  colors: colors),
              _FeatureRow(
                  icon: Icons.check_circle_outline,
                  label: 'Без рекламы',
                  colors: colors),
              _FeatureRow(
                  icon: Icons.check_circle_outline,
                  label: 'Приоритетная поддержка',
                  colors: colors),

              const Spacer(),


              ElevatedButton(
                onPressed: _isLoading ? null : _onContinue,
                child: _isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text('Продолжить'),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  'Отмените в любое время',
                  style: TextStyle(fontSize: 13, color: colors.muted),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final AppColors colors;

  const _FeatureRow({
    required this.icon,
    required this.label,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 18, color: colors.success),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(fontSize: 14, color: colors.onSurface)),
        ],
      ),
    );
  }
}
