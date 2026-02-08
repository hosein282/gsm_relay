// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaigns.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Campaigns _$CampaignsFromJson(Map<String, dynamic> json) => Campaigns(
      success: json['success'] as bool?,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => Campaign.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CampaignsToJson(Campaigns instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('success', instance.success);
  writeNotNull('result', instance.result?.map((e) => e.toJson()).toList());
  writeNotNull('pagination', instance.pagination?.toJson());
  return val;
}
