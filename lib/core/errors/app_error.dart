class AppError {
  final String message; 
  final String? details;
  final String? code;

  AppError({
    required this.message,
    this.details,
    this.code,
  });
}