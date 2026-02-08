// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Campaign _$CampaignFromJson(Map<String, dynamic> json) => Campaign(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      campaignId: json['campaignId'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'IRT',
      originalAmount: (json['originalAmount'] as num?)?.toDouble(),
      status: $enumDecodeNullable(_$PaymentStatusEnumMap, json['status']),
      paymentMethod:
          $enumDecodeNullable(_$PaymentMethodEnumMap, json['paymentMethod']),
      paymentType:
          $enumDecodeNullable(_$DonationTypeEnumMap, json['paymentType']) ??
              DonationType.PUBLIC,
      gatewayName: json['gatewayName'] as String?,
      gatewayId: json['gatewayId'] as String?,
      gatewayData: json['gatewayData'] as Map<String, dynamic>?,
      trackingCode: json['trackingCode'] as String?,
      refId: json['refId'] as String?,
      message: json['message'] as String?,
      isAnonymous: json['isAnonymous'] as bool? ?? false,
      showAmount: json['showAmount'] as bool? ?? true,
      taxAmount: (json['taxAmount'] as num?)?.toDouble() ?? 0,
      feeAmount: (json['feeAmount'] as num?)?.toDouble() ?? 0,
      netAmount: (json['netAmount'] as num?)?.toDouble(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      paidAt: json['paidAt'] == null
          ? null
          : DateTime.parse(json['paidAt'] as String),
      verifiedAt: json['verifiedAt'] == null
          ? null
          : DateTime.parse(json['verifiedAt'] as String),
      progress: (json['progress'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CampaignToJson(Campaign instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('userId', instance.userId);
  writeNotNull('campaignId', instance.campaignId);
  writeNotNull('amount', instance.amount);
  writeNotNull('currency', instance.currency);
  writeNotNull('originalAmount', instance.originalAmount);
  writeNotNull('status', _$PaymentStatusEnumMap[instance.status]);
  writeNotNull('paymentMethod', _$PaymentMethodEnumMap[instance.paymentMethod]);
  writeNotNull('paymentType', _$DonationTypeEnumMap[instance.paymentType]);
  writeNotNull('gatewayName', instance.gatewayName);
  writeNotNull('gatewayId', instance.gatewayId);
  writeNotNull('gatewayData', instance.gatewayData);
  writeNotNull('trackingCode', instance.trackingCode);
  writeNotNull('refId', instance.refId);
  writeNotNull('message', instance.message);
  writeNotNull('isAnonymous', instance.isAnonymous);
  writeNotNull('showAmount', instance.showAmount);
  writeNotNull('taxAmount', instance.taxAmount);
  writeNotNull('feeAmount', instance.feeAmount);
  writeNotNull('netAmount', instance.netAmount);
  writeNotNull('progress', instance.progress);
  writeNotNull('createdAt', instance.createdAt?.toIso8601String());
  writeNotNull('updatedAt', instance.updatedAt?.toIso8601String());
  writeNotNull('paidAt', instance.paidAt?.toIso8601String());
  writeNotNull('verifiedAt', instance.verifiedAt?.toIso8601String());
  return val;
}

const _$PaymentStatusEnumMap = {
  PaymentStatus.PENDING: 'PENDING',
  PaymentStatus.PAID: 'PAID',
  PaymentStatus.FAILED: 'FAILED',
  PaymentStatus.CANCELLED: 'CANCELLED',
  PaymentStatus.REFUNDED: 'REFUNDED',
  PaymentStatus.VERIFIED: 'VERIFIED',
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.CARD: 'CARD',
  PaymentMethod.WALLET: 'WALLET',
  PaymentMethod.BANK_TRANSFER: 'BANK_TRANSFER',
  PaymentMethod.ONLINE: 'ONLINE',
  PaymentMethod.CASH: 'CASH',
  PaymentMethod.OTHER: 'OTHER',
};

const _$DonationTypeEnumMap = {
  DonationType.PUBLIC: 'PUBLIC',
  DonationType.ANONYMOUS: 'ANONYMOUS',
  DonationType.PRIVATE: 'PRIVATE',
};
