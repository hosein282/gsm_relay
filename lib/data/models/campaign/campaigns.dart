import 'package:eghame/data/models/campaign/campaign.dart';
import 'package:json_annotation/json_annotation.dart';
import '../pagination/pagination.dart';

part 'campaigns.g.dart';

@JsonSerializable()
class Campaigns {
  Campaigns({
    this.success,
    this.result,
    this.pagination,


  });

  bool? success;
  List<Campaign>? result;
  Pagination? pagination;


  factory Campaigns.fromJson(Map<String, dynamic> json) => _$CampaignsFromJson(json);

  Map<String, dynamic> toJson() => _$CampaignsToJson(this);
}
