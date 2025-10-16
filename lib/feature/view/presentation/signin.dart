import 'package:ecommerce_app/core/widget/Defaultfloatingactionbutton.dart';
import 'package:ecommerce_app/core/widget/defaultTextformfield.dart';
import 'package:ecommerce_app/core/widget/error_indicator.dart';
import 'package:ecommerce_app/core/widget/homeScreen.dart';
import 'package:ecommerce_app/core/widget/loading_indicator.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Login/Login_Request.dart';
import 'package:ecommerce_app/feature/view/presentation/signup.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_cubit.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();

    GlobalKey<FormState> formkey = GlobalKey<FormState>();
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 88, 133, 178),
      appBar: AppBar(
        title: Text('Signin', style: text.titleLarge),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(right: 10, left: 10, top: 100),
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                if (state is loginLoading) {
                  return Center(child: LoadingIndicator());
                } else if (state is loginError) {
                  return Center(
                    child: ErrorIndicator(message: 'login is not occured'),
                  );
                } else if (state is loginSuccess) {
                  // التنقل لازم يتأخر بعد ما يرسم الـ UI
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  });
                  return SizedBox.shrink(); // علشان يرضى يبني حاجة
                }

                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Welcome Back To your app', style: text.titleMedium),
                    Text(
                      'Please sign in with your mail',
                      style: text.titleSmall,
                    ),
                    SizedBox(height: 15),
                    Text('E-mail address', style: text.titleMedium),
                    defaulttextformfield(
                      Icon(Icons.add_ic_call_outlined),
                      controller: emailcontroller,
                      hinttext: 'enter your email address',
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty ||
                            !value.contains('@')) {
                          return 'email address is required';
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    Text('Password', style: text.titleMedium),
                    defaulttextformfield(
                      Icon(Icons.add_ic_call_outlined),
                      controller: passwordcontroller,
                      ispassword: true,
                      hinttext: 'enter your password',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'password is required';
                        }
                      },
                    ),
                    Container(
                      alignment: Alignment.centerRight,
                      child: Text('Forgot password?', style: text.titleMedium),
                    ),
                    SizedBox(height: 20),
                    Defaultfloatingactionbutton(
                      floationactiontext: 'Signin',
                      onPressed: () async {
                        if (formkey.currentState!.validate()) {
                          BlocProvider.of<AuthCubit>(context).login(
                            LoginRequest(
                              email: emailcontroller.text,
                              password: passwordcontroller.text,
                            ),
                          );
                        }
                      },
                    ),
                    SizedBox(height: 20),
                    Container(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (context) => Signup()),
                          );
                        },
                        child: Text(
                          'Don’t have an account? Create Account',
                          style: text.titleMedium,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
