import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final smallGap = SizedBox(height: 8);
    final mediumGap = SizedBox(height: 16);
    final bigGap = SizedBox(height: 24);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 32),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          "Create an account",
          style: TextStyle(
            fontSize: 18,
            fontFamily: 'Open Sans Bold',
            color: Colors.black87,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Divider(height: 1, color: Colors.grey[300]),

            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 450),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Join the community",
                          style: TextStyle(
                            fontSize: 28,
                            fontFamily: 'Open Sans Bold',
                            color: Colors.black87,
                          ),
                        ),

                        smallGap,

                        Text(
                          "Share road conditions and help other travelers.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),

                        bigGap,

                        MyTextFormFieldWidget(
                          controller: nameController,
                          labelText: "Full name",
                          hintText: "Your full name",
                          keyboardType: TextInputType.name,
                        ),

                        mediumGap,

                        MyTextFormFieldWidget(
                          controller: emailController,
                          labelText: "Email address",
                          hintText: "name@example.com",
                          keyboardType: TextInputType.emailAddress,
                        ),

                        mediumGap,

                        MyTextFormFieldWidget(
                          controller: passwordController,
                          labelText: "Password",
                          hintText: "Create a password",
                          keyboardType: TextInputType.visiblePassword,
                          isObscure: hidePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey[600],
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                        ),

                        mediumGap,

                        MyTextFormFieldWidget(
                          controller: confirmPasswordController,
                          labelText: "Confirm password",
                          hintText: "Repeat your password",
                          keyboardType: TextInputType.visiblePassword,
                          isObscure: hideConfirmPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              hideConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey[600],
                            ),
                            onPressed: () {
                              setState(() {
                                hideConfirmPassword = !hideConfirmPassword;
                              });
                            },
                          ),
                        ),

                        bigGap,

                        SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              Navigator.pop(context);
                            },
                            child: Text(
                              "Create account",
                              style: TextStyle(
                                fontFamily: 'Open Sans Bold',
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),

                        smallGap,

                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              "Already registered?",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey[700],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                "Sign in",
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
          ],
        ),
      ),
    );
  }
}
