import 'package:flutter/widgets.dart';
import 'package:hw_43/app.dart';
import 'package:hw_43/app_config.dart';

void main() {
  runApp(
    const MyApp(
      config: AppConfig(flavor: AppFlavor.dev, appTitle: 'Card Duel Dev'),
    ),
  );
}
