import 'package:barter_ethio/providers/requests_provider.dart';
import 'package:barter_ethio/services/api_service.dart';
import 'package:barter_ethio/services/requests_service.dart';
import 'package:flutter_test/flutter_test.dart';

class _CountingRequestsService extends RequestsService {
  int requestCount = 0;

  _CountingRequestsService() : super(ApiService());

  @override
  Future<Map<String, dynamic>> list({
    String scope = 'all',
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? q,
    String? type,
    String? status,
    double? lat,
    double? lng,
    double? radiusKm,
    String? location,
  }) async {
    requestCount++;
    return {
      'items': const [],
      'pagination': const {'hasMore': false},
    };
  }
}

void main() {
  test(
    'does not refetch an already-loaded empty feed when revisiting a tab',
    () async {
      final service = _CountingRequestsService();
      final feed = WantedFeedNotifier(service, () => null, 'all');

      await feed.ensureLoaded();
      await feed.ensureLoaded();

      expect(service.requestCount, 1);
      expect(feed.state.loaded, isTrue);

      feed.dispose();
    },
  );
}
