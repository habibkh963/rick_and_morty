import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../local/cache_helper.dart';
import 'base_url.dart';

class DioHelper {
  static late Dio dio;
  static late BuildContext appContext;
  static FToast fToast = FToast();

  static init({
    required BuildContext context,
    String? authorizationHeader,
    String? contentTypeHeader,
  }) {
    appContext = context;

    dio = Dio(BaseOptions(baseUrl: "${Config.baseURL}/"));
    String locale = CacheHelper.getData(key: 'locale');

    dio.options.headers = {
      'Content-Type': 'application/json',
      'Accept-Language': 'en',
    };

    if (kDebugMode) {
      dio.interceptors.add(LogInterceptor());
    }
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
  }) async {
    final headers = {
      'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
      'Content-Type': 'application/json',
      'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
    };

    return await dio.get(
      url,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
    );
  }

  static Future<Response> postData({
    required String url,
    // Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    final options = Options(
      headers: {
        'accept': '*/*',
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );
    final response = await dio.post(
      url,
      // data: data,
      options: options,
    );
    return response;
  }

  static Future<Response> postWithData({
    required String url,
    dynamic data,
    Map<String, dynamic>? headers,
  }) async {
    final options = Options(
      headers: {
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );
    final response = await dio.post(url, data: data, options: options);

    return response;
  }

  static Future<Response> postDataWithFormData({
    required String url,
    required FormData formData,
  }) async {
    final options = Options(
      headers: {
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );
    final response = await dio.post(url, data: formData, options: options);
    return response;
  }

  static Future<Response> putDataWithFormData({
    required String url,
    required FormData formData,
  }) async {
    final options = Options(
      headers: {
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );

    final response = await dio.put(url, data: formData, options: options);
    return response;
  }

  static Future<Response> putData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    return dio.put(url, queryParameters: query, data: data);
  }

  static Future<Response> patchData({required String url}) async {
    return dio.patch(
      url,
      options: Options(
        headers: {
          'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
          'Content-Type': 'application/json',
          'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
        },
      ),
    );
  }

  static Future<Response> patchwithData({
    required String url,
    required dynamic data,
  }) async {
    return dio.patch(
      url,
      options: Options(
        headers: {
          'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
          'Content-Type': 'application/json',
          'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
        },
      ),
      data: data,
    );
  }

  static Future<Response> postDataMulti({
    required String url,
    required dynamic data,
  }) async {
    final options = Options(
      headers: {
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );
    final response = await dio.post(url, data: data, options: options);
    return response;
  }

  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? data,
  }) async {
    final options = Options(
      headers: {
        'Authorization': "Bearer ${CacheHelper.getData(key: 'token')}",
        'Content-Type': 'application/json',
        'x-fcm-token': CacheHelper.getData(key: 'dtoken'),
      },
    );
    final response = await dio.delete(url, data: data, options: options);
    return response;
  }
}
