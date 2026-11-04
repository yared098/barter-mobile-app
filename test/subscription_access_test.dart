import 'package:barter_ethio/utils/subscription_access.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const now = '2026-11-04T06:00:00Z';

  test('grants access for active PRO and daily pass expiries', () {
    final currentTime = DateTime.parse(now);
    expect(
      hasPaidAccess({'proExpiresAt': '2026-11-05T00:00:00Z'}, now: currentTime),
      isTrue,
    );
    expect(
      hasPaidAccess({
        'dailyPassExpiresAt': '2026-11-05T00:00:00Z',
      }, now: currentTime),
      isTrue,
    );
  });

  test('does not grant access for missing, expired, or invalid expiries', () {
    final currentTime = DateTime.parse(now);
    expect(hasPaidAccess(null, now: currentTime), isFalse);
    expect(hasPaidAccess({'tier': 'PRO'}, now: currentTime), isFalse);
    expect(
      hasPaidAccess({'proExpiresAt': 'not-a-date'}, now: currentTime),
      isFalse,
    );
    expect(
      hasPaidAccess({'proExpiresAt': '2026-11-03T00:00:00Z'}, now: currentTime),
      isFalse,
    );
  });

  test('grants access only when remaining credits are positive', () {
    expect(hasPaidAccess({'creditsRemaining': 1}), isTrue);
    expect(hasPaidAccess({'creditsRemaining': 0}), isFalse);
    expect(hasPaidAccess({'creditsRemaining': '1'}), isFalse);
  });
}
