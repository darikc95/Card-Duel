enum AppFlavor { dev, prod }

class AppConfig {
  final AppFlavor flavor;
  final String appTitle;

  const AppConfig({required this.flavor, required this.appTitle});

  bool get isDev => flavor == AppFlavor.dev;
}
