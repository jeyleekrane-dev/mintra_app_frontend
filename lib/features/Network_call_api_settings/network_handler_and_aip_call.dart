import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
class NetworkHandler {
  static final client = http.Client();
  static final storage = FlutterSecureStorage();
  static Future <String> post (var body, String endPoint) async{
    var response = await client.post(buildUrl(endPoint), body: body, headers: {
      "Content-Type": "application/json",
      "Accept": "application/json",
    });
    return response.body ;
  }
 static Uri buildUrl (String endPoint){
    String host = "http://192.168.0.167:8000/api/v1/";
    final apiPath = host + endPoint ;
    return Uri.parse(apiPath);

  }
  static  Future<void>  storeToken (String auth_token)async{
    await storage.write(key: "auth_token", value: auth_token);
  }
  static Future  <String?>getToken (String auth_token) async {
   return await storage.read(key: "auth_token");
  }
}