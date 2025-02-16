import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get_connect/http/src/exceptions/exceptions.dart';
import 'package:gsm_relay/utils/widgets/network_exception.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';


class ApiResult<T> {
  ApiStatus? status;
  T? data; //dynamic
  NetworkExceptions? error;

  ApiResult({this.status, this.data, this.error});

  ApiResult<T> success(T? data) {
    return ApiResult(status: ApiStatus.success, data: data);
  }

  ApiResult<T> failure(NetworkExceptions error) {
    // CustomSnackBar(status: SnackStatus.error,text: error.message.toString());

    return ApiResult(status: ApiStatus.failure, error: error);
  }
}

enum ApiStatus { success, failure }
