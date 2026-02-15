import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';

import '../../constants/constants.dart';

part 'campaign.g.dart';

@JsonSerializable()
class Campaign {
  Campaign({
     this.id,
     this.title,
     this.slug,
    this.description,
    this.shortDescription,
    this.coverImage,
    this.gallery,
     this.targetAmount,
     this.currentAmount,
    this.currency = 'IRT',
     this.status,
     this.category,
    this.priority = 0,
    this.startDate,
    this.endDate,
    this.isUrgent = false,
    this.metaTitle,
    this.metaDescription,
    this.tags,
    this.viewCount = 0,
    this.donationCount = 0,
    this.donorCount = 0,
    this.userId,
     this.createdAt,
     this.updatedAt,
    this.publishedAt,
    this.province,
    this.state,

  });

   String? id;
   String? title;
   String? slug;
   String? description;
   String? shortDescription;
   String? coverImage;
   Map<String, dynamic>? gallery;
   double? targetAmount;
   double? currentAmount;
   String? currency;
   CampaignStatus? status;
   CampaignCategory? category;
   int? priority;
   int? state;
   String? province;
   DateTime? startDate;
   DateTime? endDate;
   bool? isUrgent;
   String? metaTitle;
   String? metaDescription;
   String? tags;
   int? viewCount;
   int? donationCount;
   int? donorCount;
   String? userId;
   DateTime? createdAt;
   DateTime? updatedAt;
   DateTime? publishedAt;

  factory Campaign.fromJson(Map<String, dynamic> json) => _$CampaignFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignToJson(this);
}
