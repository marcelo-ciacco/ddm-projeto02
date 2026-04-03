import 'package:flutter/material.dart';
import 'package:validatorless/validatorless.dart';

class LoginViewModel extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;

  String? emailValidator(String? value) {
    return Validatorless.multiple([
      Validatorless.required('Email é obrigatório'),
      Validatorless.email('Digite um email válido'),
    ])(value);
  }

  String? passwordValidator(String? value) {
    return Validatorless.multiple([
      Validatorless.required('Senha é obrigatório'),
      Validatorless.min(6, 'A senha deve ter pelo menos 6 caracteres'),
    ])(value);
  }

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<void> onLoginPressed(BuildContext context) async {
    final formValid = formKey.currentState?.validate() ?? false;

    if (!formValid) {
      return;
    }

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    isLoading = false;
    notifyListeners();

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    debugPrint("Login realizado com: $email / $password");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Login enviado para: $email"),
      ),
    );
  }

  void disposeControllers() {
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  void dispose() {
    disposeControllers();
    super.dispose();
  }
}
