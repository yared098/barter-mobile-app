bool hasPaidAccess(Map<String, dynamic>? user, {DateTime? now}) {
  if (user == null) return false;

  final currentTime = now ?? DateTime.now();
  bool isActive(Object? value) {
    final expiry = switch (value) {
      DateTime date => date,
      String text => DateTime.tryParse(text),
      _ => null,
    };
    return expiry?.isAfter(currentTime) ?? false;
  }

  final credits = user['creditsRemaining'];
  return isActive(user['proExpiresAt']) ||
      isActive(user['dailyPassExpiresAt']) ||
      (credits is num && credits > 0);
}

String tierLabel(Map<String, dynamic>? user) {
  final tier = user?['tier'];
  return tier is String && const {'PRO', 'DAILY', 'CREDIT'}.contains(tier)
      ? tier
      : '';
}

String tierSummary(Map<String, dynamic>? user, {DateTime? now}) {
  if (user == null) return 'Not signed in';

  final currentTime = now ?? DateTime.now();
  final tier = user['tier'] as String? ?? 'FREE';
  final credits = user['creditsRemaining'];

  if (tier == 'PRO') {
    final expiry = _expiryDate(user['proExpiresAt']);
    if (expiry != null && expiry.isAfter(currentTime)) {
      final days = expiry.difference(currentTime).inDays;
      final budget = user['proBudgetRemaining'];
      return 'PRO · ${budget is num ? budget.toInt() : 0} posts left · $days days';
    }
    return 'PRO plan expired';
  }

  if (tier == 'DAILY') {
    final expiry = _expiryDate(user['dailyPassExpiresAt']);
    if (expiry != null && expiry.isAfter(currentTime)) {
      final hours = expiry.difference(currentTime).inHours;
      return 'Daily Pass · ${hours}h left';
    }
    return 'Daily Pass expired';
  }

  if (tier == 'CREDIT' && credits is num && credits > 0) {
    return '${credits.toInt()} post credits';
  }

  return 'Free plan · 1 post/day';
}

DateTime? _expiryDate(Object? value) => switch (value) {
  DateTime date => date,
  String text => DateTime.tryParse(text),
  _ => null,
};
