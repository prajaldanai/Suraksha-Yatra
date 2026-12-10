import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/widgets/my_onboarding_widget.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return MyOnboardingWidget(
      imagePath: "assets/images/onboarding_journey.png",
      title: "Plan your journey",
      description: "Check reported road disruptions before traveling.",
    );
  }
}
