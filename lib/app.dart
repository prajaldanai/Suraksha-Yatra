import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/pages/splash_page.dart';
import 'package:suraksha_yatra/theme/theme_data.dart';

class SurakshaYatraApp extends StatelessWidget {
  const SurakshaYatraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Suraksha Yatra",
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: SplashPage(),
    );
  }
}
