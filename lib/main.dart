import 'package:ecommerce_app/core/constants/Appthem.dart';
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.dart';
import 'package:ecommerce_app/core/routes/route_generator.dart';
import 'package:ecommerce_app/core/widget/homeScreen.dart';
import 'package:ecommerce_app/feature/view_model/Auth_cubit/Auth_cubit.dart';
import 'package:ecommerce_app/feature/view_model/cart_cubit/cart_cubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //  Bloc.observer = MyBlocObserver();
  await Firebase.initializeApp();
  configuredependences();

  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => servicelocator.get<CartCubit>()..getcart(),
        ),
        BlocProvider(create: (_) => AuthCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const HomeScreen(),
          theme: Appthem.lighthem,
          onGenerateRoute: RouteGenerator.getRoute,
        ),
      ),
    );
  }
}
