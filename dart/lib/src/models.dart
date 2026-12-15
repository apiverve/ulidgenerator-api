/// Response models for the ULID Generator API.

/// API Response wrapper.
class UlidgeneratorResponse {
  final String status;
  final dynamic error;
  final UlidgeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UlidgeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UlidgeneratorResponse.fromJson(Map<String, dynamic> json) => UlidgeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UlidgeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the ULID Generator API.

class UlidgeneratorData {
  List<String>? ulids;
  num? count;
  num? timestamp;
  String? timestampUnit;
  String? format;
  bool? sortable;
  bool? caseInsensitive;

  UlidgeneratorData({
    this.ulids,
    this.count,
    this.timestamp,
    this.timestampUnit,
    this.format,
    this.sortable,
    this.caseInsensitive,
  });

  factory UlidgeneratorData.fromJson(Map<String, dynamic> json) => UlidgeneratorData(
      ulids: (json['ulids'] as List?)?.cast<String>(),
      count: json['count'],
      timestamp: json['timestamp'],
      timestampUnit: json['timestamp_unit'],
      format: json['format'],
      sortable: json['sortable'],
      caseInsensitive: json['case_insensitive'],
    );
}

class UlidgeneratorRequest {
  int? count;
  String? timestamp;

  UlidgeneratorRequest({
    this.count,
    this.timestamp,
  });

  Map<String, dynamic> toJson() => {
      if (count != null) 'count': count,
      if (timestamp != null) 'timestamp': timestamp,
    };
}
