// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Campaign _$CampaignFromJson(Map<String, dynamic> json) => Campaign(
      id: json['id'] as String?,
      title: json['title'] as String?,
      slug: json['slug'] as String?,
      description: json['description'] as String?,
      shortDescription: json['shortDescription'] as String?,
      coverImage: json['coverImage'] as String?,
      gallery: json['gallery'] as Map<String, dynamic>?,
      targetAmount: (json['targetAmount'] as num?)?.toDouble(),
      currentAmount: (json['currentAmount'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'IRT',
      status: $enumDecodeNullable(_$CampaignStatusEnumMap, json['status']),
      category:
          $enumDecodeNullable(_$CampaignCategoryEnumMap, json['category']),
      priority: (json['priority'] as num?)?.toInt() ?? 0,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      isUrgent: json['isUrgent'] as bool? ?? false,
      metaTitle: json['metaTitle'] as String?,
  state: json['state'] as int?,
  province: json['province'] as String?,
      metaDescription: json['metaDescription'] as String?,
      tags: json['tags'] as String?,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      donationCount: (json['donationCount'] as num?)?.toInt() ?? 0,
      donorCount: (json['donorCount'] as num?)?.toInt() ?? 0,
      userId: json['userId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      publishedAt: json['publishedAt'] == null
          ? null
          : DateTime.parse(json['publishedAt'] as String),
    );

Map<String, dynamic> _$CampaignToJson(Campaign instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('title', instance.title);
  writeNotNull('slug', instance.slug);
  writeNotNull('description', instance.description);
  writeNotNull('shortDescription', instance.shortDescription);
  writeNotNull('coverImage', instance.coverImage);
  writeNotNull('gallery', instance.gallery);
  writeNotNull('targetAmount', instance.targetAmount);
  writeNotNull('currentAmount', instance.currentAmount);
  writeNotNull('currency', instance.currency);
  writeNotNull('status', _$CampaignStatusEnumMap[instance.status]);
  writeNotNull('category', _$CampaignCategoryEnumMap[instance.category]);
  writeNotNull('priority', instance.priority);
  writeNotNull('startDate', instance.startDate?.toIso8601String());
  writeNotNull('endDate', instance.endDate?.toIso8601String());
  writeNotNull('isUrgent', instance.isUrgent);
  writeNotNull('metaTitle', instance.metaTitle);
  writeNotNull('metaDescription', instance.metaDescription);
  writeNotNull('tags', instance.tags);
  writeNotNull('viewCount', instance.viewCount);
  writeNotNull('donationCount', instance.donationCount);
  writeNotNull('donorCount', instance.donorCount);
  writeNotNull('userId', instance.userId);
  writeNotNull('province', instance.province);
  writeNotNull('state', instance.state);
  writeNotNull('createdAt', instance.createdAt?.toIso8601String());
  writeNotNull('updatedAt', instance.updatedAt?.toIso8601String());
  writeNotNull('publishedAt', instance.publishedAt?.toIso8601String());
  return val;
}

const _$CampaignStatusEnumMap = {
  CampaignStatus.DRAFT: 'DRAFT',
  CampaignStatus.ACTIVE: 'ACTIVE',
  CampaignStatus.PAUSED: 'PAUSED',
  CampaignStatus.COMPLETED: 'COMPLETED',
  CampaignStatus.CANCELLED: 'CANCELLED',
  CampaignStatus.ARCHIVED: 'ARCHIVED',
};

const _$CampaignCategoryEnumMap = {
  CampaignCategory.GHADIR: 'GHADIR',
  CampaignCategory.LOAN: 'LOAN',
  CampaignCategory.CHARITY: 'CHARITY',
  CampaignCategory.SACRIFACE: 'SACRIFACE',
  CampaignCategory.OTHER: 'OTHER',
};
