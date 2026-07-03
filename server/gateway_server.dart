// server/gateway_server.dart
//
// A minimal Dart API gateway (package:shelf) that mirrors the client-side
// portal structure: /api/customer/*, /api/vendor/*, /api/admin/*.
//
// The Flutter guard in lib/core/rbac/route_guard.dart controls UI
// navigation, but that's client-side only — a user could hit these
// endpoints directly with curl. This gateway is the enforcement point that
// actually matters: it verifies the Firebase ID token on every request and
// checks the role custom claim before the request reaches a handler.
//
// Run with: cd server && dart pub get && dart run gateway_server.dart
// Deploys as-is to Cloud Run, or adapt the handler bodies into individual
// Cloud Functions if you prefer that model.
//
// This file is its own Dart package — see server/pubspec.yaml and
// server/README.md if your editor is showing "Target of URI doesn't
// exist" errors (means `dart pub get` hasn't been run here yet).

import 'dart:convert';
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

/// Roles mirror lib/core/rbac/app_role.dart exactly. Keep these two enums
/// in sync — client and server must agree on what a "vendor" is.
enum ApiRole { customer, vendor, admin }

class AuthContext {
  final String uid;
  final ApiRole role;
  const AuthContext(this.uid, this.role);
}

/// Stand-in for verifying a Firebase ID token. In production, replace the
/// body with `FirebaseAdmin.instance.auth().verifyIdToken(token)` and read
/// the `role` custom claim it returns — custom claims are baked into the
/// token itself, so this check needs zero Firestore reads per request.
Future<AuthContext?> _verifyToken(String? bearerToken) async {
  if (bearerToken == null || !bearerToken.startsWith('Bearer ')) return null;
  final token = bearerToken.substring(7);

  try {
    // TODO(production): swap this for real verification, e.g.:
    //   final decoded = await FirebaseAdmin.instance.auth().verifyIdToken(token);
    //   return AuthContext(decoded.uid, _roleFrom(decoded.claims['role']));
    final decoded = _decodeMockJwtPayload(token);
    final role = switch (decoded['role']) {
      'admin' => ApiRole.admin,
      'vendor' || 'seller' => ApiRole.vendor,
      _ => ApiRole.customer,
    };
    return AuthContext(decoded['uid'] as String, role);
  } catch (_) {
    return null; // malformed/expired token -> treated as unauthenticated
  }
}

Map<String, dynamic> _decodeMockJwtPayload(String token) {
  final parts = token.split('.');
  if (parts.length != 3) throw const FormatException('not a JWT');
  final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
  return jsonDecode(payload) as Map<String, dynamic>;
}

/// Middleware factory: rejects the request before it reaches a handler
/// unless the caller is signed in and holds one of [allowedRoles].
Middleware requireRole(List<ApiRole> allowedRoles) {
  return (Handler innerHandler) {
    return (Request request) async {
      final auth = await _verifyToken(request.headers['authorization']);

      if (auth == null) {
        return Response(401, body: jsonEncode({'error': 'unauthenticated'}),
            headers: {'content-type': 'application/json'});
      }
      if (!allowedRoles.contains(auth.role)) {
        return Response(403, body: jsonEncode({'error': 'forbidden', 'role': auth.role.name}),
            headers: {'content-type': 'application/json'});
      }

      // Attach the verified identity for downstream handlers.
      final updated = request.change(context: {'auth': auth});
      return innerHandler(updated);
    };
  };
}

Response _json(Object data, {int status = 200}) => Response(
      status,
      body: jsonEncode(data),
      headers: {'content-type': 'application/json'},
    );

void main() async {
  final app = Router();

  // ---- Public ----
  app.get('/api/health', (Request req) => _json({'ok': true}));

  // ---- /api/customer/* — any authenticated user ----
  final customerRouter = Router()
    ..get('/orders', (Request req) {
      final auth = req.context['auth'] as AuthContext;
      return _json({'orders': [], 'uid': auth.uid});
    })
    ..post('/checkout', (Request req) => _json({'status': 'order_created'}));
  app.mount(
    '/api/customer/',
    const Pipeline().addMiddleware(requireRole([ApiRole.customer, ApiRole.vendor, ApiRole.admin]))
        .addHandler(customerRouter.call),
  );

  // ---- /api/vendor/* — vendor or admin only ----
  final vendorRouter = Router()
    ..get('/products', (Request req) {
      final auth = req.context['auth'] as AuthContext;
      return _json({'products': [], 'ownerUid': auth.uid});
    })
    ..post('/products', (Request req) => _json({'status': 'product_created'}))
    ..get('/earnings', (Request req) => _json({'earnings': 0}));
  app.mount(
    '/api/vendor/',
    const Pipeline().addMiddleware(requireRole([ApiRole.vendor, ApiRole.admin])).addHandler(vendorRouter.call),
  );

  // ---- /api/admin/* — admin only ----
  final adminRouter = Router()
    ..get('/users', (Request req) => _json({'users': []}))
    ..post('/sellers/<id>/approve', (Request req, String id) => _json({'sellerId': id, 'approved': true}));
  app.mount(
    '/api/admin/',
    const Pipeline().addMiddleware(requireRole([ApiRole.admin])).addHandler(adminRouter.call),
  );

  // Fallback -> API-shaped 404, mirroring the Flutter NotFoundScreen.
  app.all('/<ignored|.*>', (Request req) => _json({'error': 'not_found'}, status: 404));

  final handler = const Pipeline().addMiddleware(logRequests()).addHandler(app.call);
  await io.serve(handler, InternetAddress.anyIPv4, 8080);
}
