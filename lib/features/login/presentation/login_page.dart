import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../core/constants/colors.dart';
import '../../../core/constants/text_styles.dart';
import '../../home/presentation/home_page.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/login_state.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Login Successful"),
        content: const Text("Welcome! You have successfully logged in."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              // You can also navigate to a new page here
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.primaryColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70.0),
        child: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [AppColors.primaryColor, AppColors.secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight)),
          ),
          title: const Text('Welcome'),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            print(" Current State ---$state");

            if (state is LoginSuccessState) {
              _showSuccessDialog(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(),
                ),
              );
            }
          },
          builder: (context, state) {
            final isSubmitting = state is LoginSubmittedState;
            final isFailure = state is LoginFailureState;
            final isEmailValid =
                state is LoginInitial ? state.isEmailValid : true;
            final isPasswordValid =
                state is LoginInitial ? state.isPasswordValid : true;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage:
                      const AssetImage('assets/images/hipster_logo.jpg'),
                  backgroundColor: Colors.transparent,
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    filled: true,
                    fillColor: Colors.white,
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: AppColors.secondaryColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.primaryColor, width: 2),
                    ),
                    errorText: isFailure && !isEmailValid
                        ? 'Please Enter Valid Email Address'
                        : null,
                  ),
                  onChanged: (value) =>
                      context.read<LoginBloc>().add(EmailChangedEvent(value)),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    filled: true,
                    fillColor: Colors.white,
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.secondaryColor, width: 1.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: AppColors.primaryColor, width: 2),
                    ),
                    errorText: isFailure && !isPasswordValid
                        ? 'Password must be at least 6 characters'
                        : null,
                  ),
                  onChanged: (value) => context
                      .read<LoginBloc>()
                      .add(PasswordChangedEvent(value)),
                ),
                const SizedBox(height: 24),
                isSubmitting
                    ? const CircularProgressIndicator()
                    : GestureDetector(
                        onTap: () {
                          context.read<LoginBloc>().add(LoginSubmittedEvent());
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: AppColors.secondaryColor, width: 2),
                          ),
                          child: Text(
                            "Login",
                            style: AppTextStyles.large
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
