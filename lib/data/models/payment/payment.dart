import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

part 'payment.g.dart';

@JsonSerializable()
class Payment {
  Payment({
    this.paymentId,
    this.paymentUrl,
    this.invoiceNumber,
    this.status,
    this.role,
    this.createdAt,
    this.amount,
    this.success,
    this.message,

  });


  String? paymentId;
  String? paymentUrl;
  String? invoiceNumber;
  String? status;
  String? role;
  String? createdAt;
  int? amount;
  bool? success;
 String? message;

  factory Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentToJson(this);
}
