import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/pages/dashboard_page.dart';
import 'package:suraksha_yatra/pages/forgot_password_page.dart';
import 'package:suraksha_yatra/pages/signup_page.dart';
import 'package:suraksha_yatra/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  // hide password
  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final smallGap = SizedBox(height: 8);
    final mediumGap = SizedBox(height: 16);
    final bigGap = SizedBox(height: 24);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 450),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 83,
                      height: 83,
                      decoration: BoxDecoration(
                        color: Colors.teal[50],
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          "SY",
                          style: TextStyle(
                            fontSize: 30,
                            fontFamily: 'Open Sans Bold',
                            color: Colors.teal[800],
                          ),
                        ),
                      ),
                    ),
                  ),

                  bigGap,

                  Text(
                    "Welcome back",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontFamily: 'Open Sans Bold',
                      color: Colors.black87,
                    ),
                  ),

                  smallGap,

                  Text(
                    "Sign in to view and share road updates",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),

                  bigGap,

                  MyTextFormFieldWidget(
                    controller: emailController,
                    labelText: "Email address",
                    hintText: "Enter your email",
                    keyboardType: TextInputType.emailAddress,
                  ),

                  mediumGap,

                  MyTextFormFieldWidget(
                    controller: passwordController,
                    labelText: "Password",
                    hintText: "Enter your password",
                    keyboardType: TextInputType.visiblePassword,
                    isObscure: hidePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey[600],
                      ),
                      onPressed: () {
                        //hide password of the login page
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotPasswordPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Open Sans Bold',
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),

                  smallGap,

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DashboardPage(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign in",
                        style: TextStyle(
                          fontFamily: 'Open Sans Bold',
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  bigGap,

                  Divider(height: 1, color: Colors.grey[300]),

                  smallGap,

                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        "New to Suraksha Yatra?",
                        style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupPage(),
                            ),
                          );
                        },
                        child: Text(
                          "Create account",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: 'Open Sans Bold',
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
