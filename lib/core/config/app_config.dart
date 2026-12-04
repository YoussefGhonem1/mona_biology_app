enum Flavor { dev, prod }

class AppConfig {
  const new({required this.flavor, required this.baseUrl});

  factory fromEnvironment() {
    const flavorName = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
    const baseUrl = String.fromEnvironment(
      'BASE_URL',
      defaultValue: 'https://dev-api.example.com',
    );
    return const AppConfig(
      flavor: flavorName == 'prod' ? Flavor.prod : Flavor.dev,
      baseUrl: baseUrl,
    );
  }

  final Flavor flavor;
  final String baseUrl;

  bool get isProd => flavor == Flavor.prod;
}
