import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/pages/onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final smallGap = SizedBox(height: 24);
    final bigGap = SizedBox(height: 32);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: AppColors.selectedNavBackground,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                "S",
                                style: TextStyle(
                                  fontSize: 48,
                                  fontFamily: 'Open Sans Bold',
                                  color: AppColors.surface,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      bigGap,

                      Text(
                        "Suraksha Yatra",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 30,
                          fontFamily: 'Open Sans Bold',
                          color: AppColors.textPrimary,
                        ),
                      ),

                      smallGap,

                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.selectedNavBackground,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Report · Check · Stay informed",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Open Sans Bold',
                            color: AppColors.primaryDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(bottom: 40),
              child: SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
