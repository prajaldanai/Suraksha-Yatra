import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/widgets/my_onboarding_widget.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    // my onbarding widget
    return MyOnboardingWidget(
      imagePath: "assets/images/onboarding_report.png",
      title: "Report road incidents",
      description: "Report landslides, blocked roads and travel hazards.",
    );
  }
}
