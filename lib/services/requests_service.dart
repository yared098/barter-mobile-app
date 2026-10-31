// import 'api_service.dart';

// class RequestsService {
//   final ApiService _api;
//   RequestsService(this._api);

//   Future<List<dynamic>> list({
//     String scope = 'all',
//     String? categoryId,
//     String? q,
//     String? type,
//   }) async {
//     final qs = {
//       'scope': scope,
//       if (categoryId != null) 'categoryId': categoryId,
//       if (q != null && q.isNotEmpty) 'q': q,
//       if (type != null) 'type': type,
//     };
//     return _api.getList('/requests', query: qs);
//   }

//   Future<Map<String, dynamic>> get(String id) => _api.get('/requests/$id');

//   Future<Map<String, dynamic>> create(Map<String, dynamic> body) =>
//       _api.post('/requests', body: body);

//   Future<Map<String, dynamic>> reply(
//     String id, {
//     required String message,
//     String? productId,
//     double? offeredPrice,
//   }) =>
//       _api.post('/requests/$id/replies', body: {
//         'message': message,
//         if (productId != null) 'productId': productId,
//         if (offeredPrice != null) 'offeredPrice': offeredPrice,
//       });

//   Future<Map<String, dynamic>> acceptReply(String id, String replyId) =>
//       _api.post('/requests/$id/replies/$replyId/accept', body: {});

//   Future<void> cancel(String id) => _api.delete('/requests/$id');
//   Future<void> withdrawReply(String id, String replyId) =>
//       _api.delete('/requests/$id/replies/$replyId');
// }  

import 'api_service.dart';

class RequestsService {
  final ApiService _api;
  RequestsService(this._api);

  // ────────────────────────────────────────────────
  //  LIST — paginated envelope { items, pagination, filter }
  // ────────────────────────────────────────────────
  Future<Map<String, dynamic>> list({
    String scope = 'all',
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? q,
    String? type,
    String? status,
    // ⭐ geo
    double? lat,
    double? lng,
    double? radiusKm,
    String? location,
  }) async {
    final query = <String, dynamic>{
      'scope': scope,
      'page': page,
      'limit': limit,
      if (categoryId != null) 'categoryId': categoryId,
      if (q != null && q.isNotEmpty) 'q': q,
      if (type != null) 'type': type,
      if (status != null) 'status': status,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (radiusKm != null) 'radiusKm': radiusKm,
      if (location != null && location.isNotEmpty) 'location': location,
    };

    return _api.get('/requests', query: query);
  }

  // ────────────────────────────────────────────────
  //  DETAIL
  // ────────────────────────────────────────────────
  Future<Map<String, dynamic>> get(String id) => _api.get('/requests/$id');

  // ────────────────────────────────────────────────
  //  CREATE  (payload already carries isLocationRestricted, lat, lng, …)
  // ────────────────────────────────────────────────
  Future<Map<String, dynamic>> create(Map<String, dynamic> body) =>
      _api.post('/requests', body: body);

  // ────────────────────────────────────────────────
  //  REPLY  (geo fields only sent when the sheet captured them)
  // ────────────────────────────────────────────────
  Future<Map<String, dynamic>> reply(
    String id, {
    required String message,
    String? productId,
    double? offeredPrice,
    double? viewerLat,
    double? viewerLng,
    double? maxDistanceKm,
    String? viewerLocation,
  }) =>
      _api.post('/requests/$id/replies', body: {
        'message': message,
        if (productId != null) 'productId': productId,
        if (offeredPrice != null) 'offeredPrice': offeredPrice,
        if (viewerLat != null) 'viewerLat': viewerLat,
        if (viewerLng != null) 'viewerLng': viewerLng,
        if (maxDistanceKm != null) 'maxDistanceKm': maxDistanceKm,
        if (viewerLocation != null) 'viewerLocation': viewerLocation,
      });

  // ────────────────────────────────────────────────
  //  ACCEPT / CANCEL / WITHDRAW
  // ────────────────────────────────────────────────
  Future<Map<String, dynamic>> acceptReply(String id, String replyId) =>
      _api.post('/requests/$id/replies/$replyId/accept', body: {});

  Future<void> cancel(String id) => _api.delete('/requests/$id');

  Future<void> withdrawReply(String id, String replyId) =>
      _api.delete('/requests/$id/replies/$replyId');
}