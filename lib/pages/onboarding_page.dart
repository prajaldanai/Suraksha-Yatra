import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/pages/login_page.dart';
import 'package:suraksha_yatra/pages/onboarding_page1.dart';
import 'package:suraksha_yatra/pages/onboarding_page2.dart';
import 'package:suraksha_yatra/pages/onboarding_page3.dart';
import 'package:suraksha_yatra/widgets/my_button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  //final controller

  final PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Open Sans Bold',
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 500),
                  child: Column(
                    children: [
                      Expanded(
                        child: PageView(
                          controller: pageController,
                          onPageChanged: (index) {
                            setState(() {
                              currentPage = index;
                            });
                          },
                          children: [
                            OnboardingPage1(),
                            OnboardingPage2(),
                            OnboardingPage3(),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: currentPage == 0 ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: currentPage == 0
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: currentPage == 1 ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: currentPage == 1
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          SizedBox(width: 8),
                          Container(
                            width: currentPage == 2 ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: currentPage == 2
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 16),

                      Padding(
                        padding: EdgeInsets.fromLTRB(24, 0, 24, 24),
                        child: MyButtonWidget(
                          text: currentPage == 2 ? "Get started" : "Next",
                          onPressed: () {
                            if (currentPage < 2) {
                              pageController.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
