import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'app.dart';
import 'core/index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.init(useMockData: kIsWeb);
  runApp(const App());
}
