import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

final servicelocator = GetIt.instance;

@InjectableInit()
void configuredependences() => servicelocator.init();

@module
abstract class RegisterModule {
  @singleton
  Dio get dio {
    final dio = Dio(BaseOptions(baseUrl: Apiconstant.baseUrl));

    // dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) async {
    //       final sharedpref = await SharedPreferences.getInstance();
    //       final token = sharedpref.getString(Cachconstants.sharedTokenKey);
    //       if (token != null) {
    //         // options.headers[Apiconstant.apiTokenKey] = token;
    //         options.headers['Authorization'] = 'Bearer $token';
    //       }
    //       handler.next(options); // لازم في جميع الحالات
    //     },
    //   ),
    // );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final sharedPref = await SharedPreferences.getInstance();
          final token = sharedPref.getString(Cachconstants.sharedTokenKey);

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          options.headers['Content-Type'] = 'application/json';
          options.headers['Accept'] = 'application/json';

          handler.next(options); // لازم في جميع الحالات
        },
      ),
    );
    return dio;
  }
}
