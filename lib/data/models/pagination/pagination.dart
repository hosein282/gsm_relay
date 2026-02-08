import 'dart:ui';

import 'package:json_annotation/json_annotation.dart';


part 'pagination.g.dart';

@JsonSerializable()
class Pagination {
  Pagination({
    this.page,
    this.limit,
    this.total,
    this.totalPages,


  });

  int? page;
  int? limit;
  int? total;
  int? totalPages;


  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
