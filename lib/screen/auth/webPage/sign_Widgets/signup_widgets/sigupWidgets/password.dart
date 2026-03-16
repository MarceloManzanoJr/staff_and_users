import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/utils/constant/text_string.dart';




class SignUpPasswordStep extends StatefulWidget {
  const SignUpPasswordStep({super.key});

  @override
  State<SignUpPasswordStep> createState() => SignUpPasswordStepState();
}

class SignUpPasswordStepState extends State<SignUpPasswordStep> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  bool lengthValid = false;
  bool typesValid = false;
  bool matchValid = false;

  void validatePassword() {
    final password = passwordController.text;
    final confirm = confirmController.text;

    lengthValid =
        password.length >= 8 &&
        password.length <= 30 &&
        RegExp(r'^[A-Za-z0-9!@#\$&*~]+$').hasMatch(password);

    int typesCount = 0;
    if (RegExp(r'[A-Za-z]').hasMatch(password)) typesCount++;
    if (RegExp(r'\d').hasMatch(password)) typesCount++;
    if (RegExp(r'[!@#\$&*~]').hasMatch(password)) typesCount++;
    typesValid = typesCount >= 2;

    matchValid = password.isNotEmpty && password == confirm;

    setState(() {});
  }

  Widget buildCheck(String text, bool valid) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Iconsax.tick_circle,
          size: 18,
          color: valid ? Colors.green : Colors.grey.shade400,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.labelMedium),
        ),
      ],
    );
  }

  InputDecoration buildPasswordDecoration(
    String label,
    TextEditingController controller,
    bool obscure,
    VoidCallback toggle,
  ) {
    
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.grey),
      suffixIcon: controller.text.isNotEmpty
          ? IconButton(
              icon: Icon(obscure ? Iconsax.eye : Iconsax.eye_slash, size: 20),
              onPressed: toggle,
            )
          : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey("password"),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: passwordController,
          obscureText: _obscurePassword,
          onChanged: (_) => validatePassword(),
          decoration: buildPasswordDecoration(
            ATexts.password,
            passwordController,
            _obscurePassword,
            () => setState(() => _obscurePassword = !_obscurePassword),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: confirmController,
          obscureText: _obscureConfirm,
          onChanged: (_) => validatePassword(),
          decoration: buildPasswordDecoration(
            ATexts.confirmPassword,
            confirmController,
            _obscureConfirm,
            () => setState(() => _obscureConfirm = !_obscureConfirm),
          ),
        ),

        const SizedBox(height: 16),
        buildCheck(ATexts.condition0, lengthValid),
        const SizedBox(height: 8),
        buildCheck(ATexts.condition1, typesValid),
        const SizedBox(height: 8),
        buildCheck(ATexts.condition2, matchValid),
      ],
    );
  }
}
