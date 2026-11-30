/// Response models for the Sudoku Generator API.

/// API Response wrapper.
class SudokuResponse {
  final String status;
  final dynamic error;
  final SudokuData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SudokuResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SudokuResponse.fromJson(Map<String, dynamic> json) => SudokuResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SudokuData.fromJson(json['data']) : null,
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

/// Response data for the Sudoku Generator API.

class SudokuData {
  SudokuDataPuzzle? puzzle;
  SudokuDataSolution? solution;
  String? difficulty;

  SudokuData({
    this.puzzle,
    this.solution,
    this.difficulty,
  });

  factory SudokuData.fromJson(Map<String, dynamic> json) => SudokuData(
      puzzle: json['puzzle'] != null ? SudokuDataPuzzle.fromJson(json['puzzle']) : null,
      solution: json['solution'] != null ? SudokuDataSolution.fromJson(json['solution']) : null,
      difficulty: json['difficulty'],
    );
}

class SudokuDataPuzzle {
  String? grid;
  String? html;
  SudokuDataPuzzleImage? image;

  SudokuDataPuzzle({
    this.grid,
    this.html,
    this.image,
  });

  factory SudokuDataPuzzle.fromJson(Map<String, dynamic> json) => SudokuDataPuzzle(
      grid: json['grid'],
      html: json['html'],
      image: json['image'] != null ? SudokuDataPuzzleImage.fromJson(json['image']) : null,
    );
}

class SudokuDataPuzzleImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  SudokuDataPuzzleImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory SudokuDataPuzzleImage.fromJson(Map<String, dynamic> json) => SudokuDataPuzzleImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class SudokuDataSolution {
  String? grid;
  String? html;
  SudokuDataSolutionImage? image;

  SudokuDataSolution({
    this.grid,
    this.html,
    this.image,
  });

  factory SudokuDataSolution.fromJson(Map<String, dynamic> json) => SudokuDataSolution(
      grid: json['grid'],
      html: json['html'],
      image: json['image'] != null ? SudokuDataSolutionImage.fromJson(json['image']) : null,
    );
}

class SudokuDataSolutionImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  SudokuDataSolutionImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory SudokuDataSolutionImage.fromJson(Map<String, dynamic> json) => SudokuDataSolutionImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class SudokuRequest {
  String? difficulty;

  SudokuRequest({
    this.difficulty,
  });

  Map<String, dynamic> toJson() => {
      if (difficulty != null) 'difficulty': difficulty,
    };
}
