class HttpConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://192.168.197.218:3000/',
  );

  // Image
  static const String imageBaseUrl = '${baseUrl}uploads/';
}
