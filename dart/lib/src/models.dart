/// Response models for the Historical Figures API.

/// API Response wrapper.
class HistoricalfiguresResponse {
  final String status;
  final dynamic error;
  final HistoricalfiguresData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  HistoricalfiguresResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory HistoricalfiguresResponse.fromJson(Map<String, dynamic> json) => HistoricalfiguresResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? HistoricalfiguresData.fromJson(json['data']) : null,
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

/// Response data for the Historical Figures API.

class HistoricalfiguresData {
  String? query;
  num? count;
  List<HistoricalfiguresDataPeopleItem>? people;
  String? dataAsOf;

  HistoricalfiguresData({
    this.query,
    this.count,
    this.people,
    this.dataAsOf,
  });

  factory HistoricalfiguresData.fromJson(Map<String, dynamic> json) => HistoricalfiguresData(
      query: json['query'],
      count: json['count'],
      people: (json['people'] as List?)?.map((e) => HistoricalfiguresDataPeopleItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'],
    );
}

class HistoricalfiguresDataPeopleItem {
  String? id;
  String? name;
  String? description;
  String? gender;
  String? birthDate;
  num? birthYear;
  String? birthPlace;
  String? deathDate;
  num? deathYear;
  String? deathPlace;
  num? ageAtDeath;
  String? era;
  List<String>? centuries;
  List<String>? nationality;
  List<String>? occupations;
  List<String>? knownFor;
  List<String>? positionsHeld;
  List<dynamic>? awards;
  List<dynamic>? education;
  List<String>? alsoKnownAs;

  HistoricalfiguresDataPeopleItem({
    this.id,
    this.name,
    this.description,
    this.gender,
    this.birthDate,
    this.birthYear,
    this.birthPlace,
    this.deathDate,
    this.deathYear,
    this.deathPlace,
    this.ageAtDeath,
    this.era,
    this.centuries,
    this.nationality,
    this.occupations,
    this.knownFor,
    this.positionsHeld,
    this.awards,
    this.education,
    this.alsoKnownAs,
  });

  factory HistoricalfiguresDataPeopleItem.fromJson(Map<String, dynamic> json) => HistoricalfiguresDataPeopleItem(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      gender: json['gender'],
      birthDate: json['birthDate'],
      birthYear: json['birthYear'],
      birthPlace: json['birthPlace'],
      deathDate: json['deathDate'],
      deathYear: json['deathYear'],
      deathPlace: json['deathPlace'],
      ageAtDeath: json['ageAtDeath'],
      era: json['era'],
      centuries: (json['centuries'] as List?)?.cast<String>(),
      nationality: (json['nationality'] as List?)?.cast<String>(),
      occupations: (json['occupations'] as List?)?.cast<String>(),
      knownFor: (json['knownFor'] as List?)?.cast<String>(),
      positionsHeld: (json['positionsHeld'] as List?)?.cast<String>(),
      awards: (json['awards'] as List?)?.cast<dynamic>(),
      education: (json['education'] as List?)?.cast<dynamic>(),
      alsoKnownAs: (json['alsoKnownAs'] as List?)?.cast<String>(),
    );
}

class HistoricalfiguresRequest {
  String? name;
  String? id;
  String? occupation;
  String? country;
  String? century;
  int? limit;

  HistoricalfiguresRequest({
    this.name,
    this.id,
    this.occupation,
    this.country,
    this.century,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (id != null) 'id': id,
      if (occupation != null) 'occupation': occupation,
      if (country != null) 'country': country,
      if (century != null) 'century': century,
      if (limit != null) 'limit': limit,
    };
}
