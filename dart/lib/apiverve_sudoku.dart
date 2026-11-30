/// Sudoku Generator API client for Dart/Flutter
///
/// Sudoku Generator creates 9x9 Sudoku puzzle grids across multiple difficulty settings, returned as an 81-character row-major string with "-" for empty cells, plus a ready-to-render HTML table and an image. Paid plans add the full solution grid for validation or hints.
///
/// For more information, visit: https://apiverve.com/marketplace/sudoku?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_sudoku;

export 'src/client.dart';
export 'src/models.dart';
