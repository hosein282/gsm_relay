// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Payment _$PaymentFromJson(Map<String, dynamic> json) => Payment(
      paymentId: json['paymentId'] as String?,
      paymentUrl: json['paymentUrl'] as String?,
      invoiceNumber: json['invoiceNumber'] as String?,
      status: json['status'] as String?,
      role: json['role'] as String?,
      createdAt: json['createdAt'] as String?,
      amount: (json['amount'] as num?)?.toInt(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$PaymentToJson(Payment instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('paymentId', instance.paymentId);
  writeNotNull('paymentUrl', instance.paymentUrl);
  writeNotNull('invoiceNumber', instance.invoiceNumber);
  writeNotNull('status', instance.status);
  writeNotNull('role', instance.role);
  writeNotNull('createdAt', instance.createdAt);
  writeNotNull('amount', instance.amount);
  writeNotNull('success', instance.success);
  writeNotNull('message', instance.message);
  return val;
}
