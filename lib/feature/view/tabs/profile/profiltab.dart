import 'package:ecommerce_app/feature/view/presentation/signup.dart';
import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/widget/defaultTextformfield.dart';
import 'package:flutter/material.dart';

class Profiltab extends StatelessWidget {
  const Profiltab({super.key});

  @override
  Widget build(BuildContext context) {
    final namecontroller = TextEditingController();
    final mobilecontroller = TextEditingController();
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();

    GlobalKey<FormState> formkey = GlobalKey<FormState>();
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,

        body: Container(
          padding: EdgeInsets.all(10),
          child: Form(
            key: formkey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Welcome in your profil',
                        style: text.titleMedium?.copyWith(color: Colors.grey),
                      ),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Appcolor.sidebarColor,
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            child: Container(
                              alignment: Alignment.center,
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: TextButton(
                                onPressed: () {},
                                child: Icon(
                                  Icons.edit,
                                  color: Appcolor.textcolor,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Text('your Full Name', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: namecontroller,
                    hinttext: 'enter your full name',
                  ),
                  SizedBox(height: 20),
                  Text('your Mobile Number', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: mobilecontroller,
                    hinttext: 'enter your mobile no.',
                  ),
                  SizedBox(height: 20),
                  Text('your E-mail address', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: emailcontroller,
                    hinttext: 'enter your email address',
                  ),
                  SizedBox(height: 20),
                  Text('your Password', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: passwordcontroller,
                    hinttext: 'enter your password',
                    ispassword: true,
                  ),
                  SizedBox(height: 20),
                  Text('your addrss', style: text.titleMedium),
                  defaulttextformfield(
                    Icon(Icons.add_ic_call_outlined),
                    controller: passwordcontroller,
                    hinttext: 'your addrss',
                    ispassword: true,
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (context) => Signup()));
                    },
                    child: Container(
                      alignment: Alignment.center,
                      height: 50,
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        'Don’t have an account? Create Account',
                        style: TextStyle(color: Colors.white),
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
