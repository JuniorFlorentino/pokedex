import 'package:dio/dio.dart';

abstract class ClientApp {
  Future<dynamic> get(String url, {Map<String, dynamic>? queryParameters});
  Future<dynamic> post(String url, {Map<String, dynamic>? body});
  Future<dynamic> put(String url, {Map<String, dynamic>? body});
  Future<dynamic> delete(String url, {Map<String, dynamic>? body});
}

class ClientAppImpl implements ClientApp {
  final Dio dio;

  ClientAppImpl({required this.dio});

  @override
  Future<Response<dynamic>> get(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(url, queryParameters: queryParameters);
  }

  @override
  Future<Response<dynamic>> post(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    return await dio.post(url, data: body);
  }

  @override
  Future<Response<dynamic>> put(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    return await dio.put(url, data: body);
  }

  @override
  Future<Response<dynamic>> delete(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    return await dio.delete(url, data: body);
  }
}
