import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

import '../../constants/constants.dart';

part 'donation.g.dart';

@JsonSerializable()
class Campaign {
  Campaign({
    this.id,
    this.userId,
    this.campaignId,
    this.amount,
    this.currency = 'IRT',
    this.originalAmount,
    required this.status,
    required this.paymentMethod,
    this.paymentType = DonationType.PUBLIC,
    this.gatewayName,
    this.gatewayId,
    this.gatewayData,
    this.trackingCode,
    this.refId,
    this.message,
    this.isAnonymous = false,
    this.showAmount = true,
    this.taxAmount = 0,
    this.feeAmount = 0,
    this.netAmount,
    this.createdAt,
    this.updatedAt,
    this.paidAt,
    this.verifiedAt,
    this.progress

  });

  String? id;
  String? userId;
  String? campaignId;
  double? amount;
  String? currency;
  double?  originalAmount;
  PaymentStatus? status;
  PaymentMethod? paymentMethod;
  DonationType? paymentType;
  String?  gatewayName;
  String?  gatewayId;
  Map<String, dynamic>? gatewayData;
  String?  trackingCode;
  String?  refId;
  String?  message;
  bool? isAnonymous;
  bool? showAmount;
  double? taxAmount;
  double? feeAmount;
  double? netAmount;
  double? progress;
  DateTime? createdAt;
  DateTime? updatedAt;
  DateTime?  paidAt;
  DateTime?  verifiedAt;

  factory Campaign.fromJson(Map<String, dynamic> json) => _$CampaignFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignToJson(this);
}
