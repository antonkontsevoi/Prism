class ApiConstants {
  ApiConstants._();

  // Replace with your actual key via --dart-define at build/run time:
  //   flutter run --dart-define=UNSPLASH_ACCESS_KEY=your_key_here
  static const String accessKey = String.fromEnvironment(
    'UNSPLASH_ACCESS_KEY',
  );

  static const String baseUrl = 'https://api.unsplash.com';
  static const String acceptVersion = 'v1';
  static const int defaultPage = 1;
  static const int defaultPerPage = 10;
  static const int maxPerPage = 30;
}
