import 'package:flutter/material.dart';
import '../controller/subscription_controller.dart';
import '../core/theme.dart';

class HomeScreen extends StatefulWidget {
  final SubscriptionController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _activePlanId;

  static const _articles = [
    _Article(
      icon: Icons.trending_up_rounded,
      title: 'Как вырасти в доходе на 40% за год',
      tag: 'Карьера',
    ),
    _Article(
      icon: Icons.psychology_rounded,
      title: 'Ментальные модели для принятия решений',
      tag: 'Мышление',
    ),
    _Article(
      icon: Icons.rocket_launch_rounded,
      title: 'Продуктивность без выгорания',
      tag: 'Продуктивность',
    ),
    _Article(
      icon: Icons.account_balance_rounded,
      title: 'Инвестиции для начинающих: с чего начать',
      tag: 'Финансы',
    ),
    _Article(
      icon: Icons.lightbulb_rounded,
      title: '10 привычек успешных людей',
      tag: 'Саморазвитие',
    ),
    _Article(
      icon: Icons.fitness_center_rounded,
      title: 'Здоровье как фундамент карьеры',
      tag: 'Здоровье',
    ),
  ];

  @override
  void initState() {
    super.initState();
    widget.controller.getActivePlanId().then((id) {
      if (mounted) setState(() => _activePlanId = id);
    });
  }

  String get _planLabel {
    if (_activePlanId == 'yearly') return 'Годовой план';
    if (_activePlanId == 'monthly') return 'Месячный план';
    return 'Premium';
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Добро пожаловать!',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: colors.onSurface,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Ваш контент уже ждёт',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: colors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [colors.primary, colors.accent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.auto_awesome,
                                  color: Colors.white, size: 14),
                              const SizedBox(width: 6),
                              Text(
                                _planLabel,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),


                    Row(
                      children: [
                        _StatCard(
                          label: 'Статей',
                          value: '128',
                          icon: Icons.article_rounded,
                          colors: colors,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          label: 'Курсов',
                          value: '24',
                          icon: Icons.school_rounded,
                          colors: colors,
                        ),
                        const SizedBox(width: 12),
                        _StatCard(
                          label: 'Подкастов',
                          value: '56',
                          icon: Icons.headphones_rounded,
                          colors: colors,
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    Text(
                      'Для вас',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),


            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ArticleCard(article: _articles[i], colors: colors),
                  ),
                  childCount: _articles.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Article {
  final IconData icon;
  final String title;
  final String tag;

  const _Article({
    required this.icon,
    required this.title,
    required this.tag,
  });
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final AppColors colors;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: colors.muted.withOpacity(0.15),
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: colors.primary, size: 22),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(fontSize: 12, color: colors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final _Article article;
  final AppColors colors;

  const _ArticleCard({required this.article, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.muted.withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(article.icon, color: colors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: colors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    article.tag,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: colors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  article.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: colors.onSurface,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right_rounded, color: colors.muted, size: 20),
        ],
      ),
    );
  }
}
