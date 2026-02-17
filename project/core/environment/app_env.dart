final class AppEnv {
  AppEnv._();
  static final AppEnv instance = AppEnv._();

  String get adaptyApiKey => const String.fromEnvironment('ADAPTY_API_KEY');

  String get appsflyerApiKey =>
      const String.fromEnvironment('APPSFLYER_API_KEY');

  String get mixpanelToken => const String.fromEnvironment(
    'MIXPANEL_TOKEN',
  );

}
