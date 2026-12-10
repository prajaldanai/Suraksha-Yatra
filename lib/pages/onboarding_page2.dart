import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/widgets/my_onboarding_widget.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return MyOnboardingWidget(
      imagePath: "assets/images/onboarding_map.png",
      title: "Stay informed",
      description: "View road incidents and check verified updates.",
    );
  }
}
