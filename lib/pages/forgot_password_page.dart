import 'package:material_ui/material_ui.dart';
import 'package:suraksha_yatra/colors/app_colors.dart';
import 'package:suraksha_yatra/widgets/my_textformfield_widget.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        // thin line below the app bar
        shape: Border(bottom: BorderSide(color: AppColors.inputBorder)),
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 32),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Reset password"),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(21, 48, 21, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 450),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "Forgot your password?",
                    style: TextStyle(
                      fontFamily: 'Open Sans Bold',
                      fontSize: 25,
                      color: AppColors.textPrimary,
                    ),
                  ),

                  SizedBox(height: 12),

                  Text(
                    "Enter the email associated with your account and we will send reset instructions.",
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  SizedBox(height: 56),

                  MyTextFormFieldWidget(
                    controller: emailController,
                    labelText: "Email address",
                    hintText: "you@example.com",
                    keyboardType: TextInputType.emailAddress,
                  ),

                  SizedBox(height: 38),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      // UI only, password reset needs the backend
                      onPressed: () {},
                      child: Text(
                        "Send reset link",
                        style: TextStyle(
                          fontFamily: 'Open Sans Bold',
                          fontSize: 16,
                        ),
                      ),
                    ),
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
