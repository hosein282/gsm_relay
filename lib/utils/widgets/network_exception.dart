import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:gsm_relay/utils/widgets/snack_bar.dart';

import '../../screens/splash/splash.dart';
import 'dialog.dart';


class NetworkExceptions {
  ErrorType? type;
  Map<String, dynamic>? message;
  int? statusCode;

  NetworkExceptions({this.type, this.message, this.statusCode});

  //
  // NetworkExceptions cancel(String message) {
  //   return NetworkExceptions(type: ErrorType.cancel);
  // }

  static NetworkExceptions getDioException(error) {
    if (error is Exception) {
      try {
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.connectionTimeout:
              NetworkExceptions(type: ErrorType.connectTimeout);
              break;
            case DioExceptionType.badCertificate:
              // TODO: Handle this case.
              break;
            case DioExceptionType.badResponse:
              int? statusCode = error.response!.statusCode;
              CustomSnackBar(
                  status: SnackStatus.error,
                text: error.response?.data['error']??"خطای ناشناخته"
                  );
              switch (error.response!.statusCode) {
                case 400:
                  return NetworkExceptions(type: ErrorType.badRequest, statusCode: error.response!.statusCode);
                case 403:
                  return NetworkExceptions(type: ErrorType.forbidden, statusCode: error.response!.statusCode);
                case 404:
                  return NetworkExceptions(type: ErrorType.notFound, statusCode: error.response!.statusCode);
                case 409:
                  return NetworkExceptions(type: ErrorType.conflict, statusCode: error.response!.statusCode);
                case 408:
                  return NetworkExceptions(type: ErrorType.requestTimeout, statusCode: error.response!.statusCode);
                case 429:
                  Get.offAll(()=>Splash());
              return NetworkExceptions(type: ErrorType.forbidden, statusCode: error.response!.statusCode);

                case 500:
                  return NetworkExceptions(type: ErrorType.internalServerError, statusCode: error.response!.statusCode);
                case 503:
                  return NetworkExceptions(type: ErrorType.serviceUnavailable, statusCode: error.response!.statusCode);
                default:
                  var responseCode = error.response!.statusCode;
                  return NetworkExceptions(
                      type: ErrorType.defaultError, message: error.response!.data, statusCode: responseCode);
              }
            case DioExceptionType.connectionError:
              if (!Get.isOverlaysOpen) {
                showConnectionDialog();
              }              break;
            case DioExceptionType.unknown:
              if (error.error is SocketException) {
                if (!Get.isOverlaysOpen) {
                  showConnectionDialog();
                }
                return NetworkExceptions(type: ErrorType.noInternetConnection);
              } else {
                return NetworkExceptions(
                  type: ErrorType.formatException,
                );
              }
            case DioExceptionType.receiveTimeout:
              if (!Get.isOverlaysOpen) {
                showConnectionDialog();
              }              break;
            case DioExceptionType.cancel:
              NetworkExceptions(
                type: ErrorType.cancel,
              );              break;
            case DioExceptionType.sendTimeout:
              // TODO: Handle this case.
              throw UnimplementedError();
          }
        } else {
          return NetworkExceptions(type: ErrorType.unexpectedError);
        }
        return NetworkExceptions();
      } on FormatException catch (e) {
        return NetworkExceptions(type: ErrorType.formatException);
      } catch (_) {
        return NetworkExceptions(type: ErrorType.unexpectedError);
      }
    } else {
      if (error.toString().contains("is not a subtype of")) {
        return NetworkExceptions(type: ErrorType.unableToProcess);
      } else {
        return NetworkExceptions(type: ErrorType.unexpectedError);
      }
    }
  }

// static String getErrorMessage(NetworkExceptions networkExceptions) {
//   var errorMessage = "";
//   switch (networkExceptions())
//   networkExceptions.when(notImplemented: () {
//     errorMessage = "Not Implemented";
//   },
//       requestCancelled: () {
//         errorMessage = "Request Cancelled";
//       },
//       internalServerError: () {
//         errorMessage = "Internal Server Error";
//       },
//       notFound: (String reason) {
//         errorMessage = reason;
//       },
//       serviceUnavailable: () {
//         errorMessage = "Service unavailable";
//       },
//       methodNotAllowed: () {
//         errorMessage = "Method Allowed";
//       },
//       badRequest: () {
//         errorMessage = "Bad request";
//       },
//       unauthorisedRequest: () {
//         errorMessage = "Unauthorised request";
//       },
//       unexpectedError: () {
//         errorMessage = "Unexpected error occurred";
//       },
//       requestTimeout: () {
//         errorMessage = "Connection request timeout";
//       },
//       noInternetConnection: () {
//         errorMessage = "No internet connection";
//       },
//       conflict: () {
//         errorMessage = "Error due to a conflict";
//       },
//       sendTimeout: () {
//         errorMessage = "Send timeout in connection with API server";
//       },
//       unableToProcess: () {
//         errorMessage = "Unable to process the data";
//       },
//       defaultError: (String error) {
//         errorMessage = error;
//       },
//       formatException: () {
//         errorMessage = "Unexpected error occurred";
//       },
//       notAcceptable: () {
//         errorMessage = "Not acceptable";
//       });
//   return errorMessage;
// }
}

showConnectionDialog() {
  CustomDialog(
    title: "ارتباط اینترنت",
    subTitle: "اینترنت خود را چک کنید",
    pText: "ادامه میدهم",
    proceedCallBack: () {
      Get.back();
    },
  ).onWillPop();
}

enum ErrorType {
  cancel,
  connectTimeout,
  receiveTimeout,
  unauthorisedRequest,
  forbidden,
  badRequest,
  notFound,
  methodNotAllowed,
  notAcceptable,
  requestTimeout,
  sendTimeout,
  conflict,
  internalServerError,
  notImplemented,
  serviceUnavailable,
  noInternetConnection,
  formatException,
  unableToProcess,
  defaultError,
  unexpectedError,
}
