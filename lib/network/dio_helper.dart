import 'package:dio/dio.dart';

class DioHelper {
  static const proxy = String.fromEnvironment('METALS_API_BASE');
  static Dio? dio;

  static bool get configured {
    final uri = Uri.tryParse(proxy);
    return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty &&
        uri.userInfo.isEmpty && !uri.hasQuery && !uri.hasFragment;
  }

  static void init() {
    if (!configured) return;
    dio = Dio(BaseOptions(
      baseUrl: proxy.endsWith('/') ? proxy : '$proxy/',
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 10),
      followRedirects: false,
    ));
  }

  static Future<Response> getData(String url) async {
    if (!const {'XAU/USD/', 'XAG/USD/'}.contains(url)) {
      throw ArgumentError('Unknown metal');
    }
    if (dio == null) throw StateError('Configure METALS_API_BASE');
    return dio!.get(url);
  }
}
