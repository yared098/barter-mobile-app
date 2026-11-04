import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_provider.dart';

final paymentHistoryProvider = FutureProvider.autoDispose<List<dynamic>>((ref) {
  return ref.watch(apiProvider).getPaymentHistory();
});
