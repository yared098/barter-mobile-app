import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../providers/payments_provider.dart';
import '../theme.dart';
import '../utils/subscription_access.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/premium_checkout_sheet.dart';

class SubscriptionHistoryScreen extends ConsumerWidget {
  const SubscriptionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final t = AppLocalizations.of(context);
    final payments = ref.watch(paymentHistoryProvider);
    final user = ref.watch(authProvider).user;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(t.plansAndPayments),
        actions: [
          TextButton(
            onPressed: () async {
              final paid = await showPremiumSheet(context);
              if (!context.mounted || !paid) return;
              await ref.read(authProvider.notifier).refreshUser();
              ref.invalidate(paymentHistoryProvider);
            },
            child: Text(
              t.premiumUpgradeTitle,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () async {
          await ref.read(authProvider.notifier).refreshUser();
          ref.invalidate(paymentHistoryProvider);
          await ref.read(paymentHistoryProvider.future);
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            _CurrentPlanCard(
              summary: tierSummary(user),
              tier: tierLabel(user),
              defaultPlanLabel: t.currentPlan,
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(2, 24, 2, 10),
              child: Text(
                t.paymentHistory,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            payments.when(
              loading: () => const Padding(
                padding: EdgeInsets.all(32),
                child: LoadingView(),
              ),
              error: (error, _) => SizedBox(
                height: 300,
                child: ErrorView(
                  message: error.toString().replaceFirst('Exception: ', ''),
                  onRetry: () => ref.invalidate(paymentHistoryProvider),
                ),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return SizedBox(
                    height: 360,
                    child: EmptyView(
                      icon: Icons.receipt_long_outlined,
                      title: t.noPaymentsYet,
                      message: t.paymentHistoryEmptyMessage,
                      actionLabel: t.explorePlans,
                      onAction: () async {
                        final paid = await showPremiumSheet(context);
                        if (!context.mounted || !paid) return;
                        await ref.read(authProvider.notifier).refreshUser();
                        ref.invalidate(paymentHistoryProvider);
                      },
                    ),
                  );
                }

                return Column(
                  children: items
                      .whereType<Map<String, dynamic>>()
                      .map(
                        (payment) => _PaymentHistoryCard(
                          payment: payment,
                          l10n: t,
                        ),
                      )
                      .toList(),
                );
              },
            ),
            const SizedBox(height: 8),
            Text(
              t.premiumUpdatesAutomatically,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrentPlanCard extends StatelessWidget {
  final String summary;
  final String tier;
  final String defaultPlanLabel;

  const _CurrentPlanCard({
    required this.summary,
    required this.tier,
    required this.defaultPlanLabel,
  });

  @override
  Widget build(BuildContext context) {
    final isPaid = tier.isNotEmpty;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              isPaid ? Icons.workspace_premium_rounded : Icons.person_outline,
              color: Colors.white,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isPaid ? '$tier plan' : defaultPlanLabel,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentHistoryCard extends StatelessWidget {
  final Map<String, dynamic> payment;
  final AppLocalizations l10n;

  const _PaymentHistoryCard({required this.payment, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final status = payment['status'] as String? ?? 'pending';
    final paid = status.toLowerCase() == 'paid';
    final createdAt = DateTime.tryParse(payment['createdAt']?.toString() ?? '');
    final date = createdAt == null
        ? l10n.dateUnavailable
        : DateFormat.yMMMd().add_jm().format(createdAt.toLocal());
    final plan = (payment['plan'] as String? ?? 'Plan')
        .replaceAll('_', ' ')
        .toUpperCase();
    final amount = (payment['amount'] as num?)?.toStringAsFixed(0) ?? '—';
    final currency = payment['currency'] as String? ?? 'ETB';

    final statusColor = switch (status.toLowerCase()) {
      'paid' => AppColors.primary,
      'pending' => const Color(0xFF9A6900),
      _ => colors.onSurfaceVariant,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outline.withValues(alpha: 0.65)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              paid ? Icons.check_rounded : Icons.receipt_long_outlined,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plan,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  status.toUpperCase(),
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$amount $currency',
            style: TextStyle(
              color: colors.onSurface,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
