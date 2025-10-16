import 'package:ecommerce_app/core/constants/apiConstant/apiconstant.dart';
import 'package:ecommerce_app/feature/Data/auth/datasources/local/Auth_local_data_source.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthSharedLocalDataSource implements AuthLocalDataSource {
  @override
 static Future<String?> getToken() async {
    final _sharedPref = await SharedPreferences.getInstance();
    return _sharedPref.getString(Cachconstants.sharedTokenKey);
  }

  @override
static  Future<void> saveToken(String token) async {
    final _sharedPref = await SharedPreferences.getInstance();
    await _sharedPref.setString(Cachconstants.sharedTokenKey, token);
  }
}
