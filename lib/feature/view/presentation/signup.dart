import 'package:ecommerce_app/core/widget/Defaultfloatingactionbutton.dart';
import 'package:ecommerce_app/core/widget/defaultTextformfield.dart';
import 'package:ecommerce_app/core/widget/error_indicator.dart';
import 'package:ecommerce_app/core/widget/loading_indicator.dart';
import 'package:ecommerce_app/feature/Data/auth/models/Register/Register_Request.dart';
import 'package:ecommerce_app/feature/view/presentation/signin.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_cubit.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    final namecontroller = TextEditingController();
    final mobilecontroller = TextEditingController();
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();

    GlobalKey<FormState> formkey = GlobalKey<FormState>();
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 88, 133, 178),
      appBar: AppBar(
        title: Text('SignUp', style: text.titleLarge),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: BlocListener<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is registerLoading) {
                  LoadingIndicator();
                } else if (state is registerError) {
                  ErrorIndicator(message: 'register is not occured');
                } else if (state is registerSuccess) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => Login()),
                  );
                }
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Full Name', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: namecontroller,
                    hinttext: 'enter your full name',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'name is required';
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  Text('Mobile Number', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: mobilecontroller,
                    hinttext: 'enter your mobile no.',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'mobile no is reqired';
                      }
                    },
                  ),
                  SizedBox(height: 20),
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
                    hinttext: 'enter your password',
                    ispassword: true,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'password is required';
                      }
                    },
                  ),
                  SizedBox(height: 20),
                  Defaultfloatingactionbutton(
                    floationactiontext: 'SignUp',
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        BlocProvider.of<AuthCubit>(context).register(
                          RegisterRequest(
                            name: namecontroller.text,
                            email: emailcontroller.text,
                            password: passwordcontroller.text,

                            phone: mobilecontroller.text,
                          ),
                        );
                      }
                    },
                  ),
                  Container(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => Login()),
                        );
                      },
                      child: Text(
                        ' Have an account? Signin !',
                        style: text.titleMedium,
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
