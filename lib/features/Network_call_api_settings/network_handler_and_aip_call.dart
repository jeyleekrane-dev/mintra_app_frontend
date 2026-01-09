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
    String host = "http://10.207.223.240:8000/api/v1/";
    final apiPath = host + endPoint ;
    return Uri.parse(apiPath);

  }
  static Future <dynamic> get (String endPoint, String? token) async{
    var response = await client.get(buildUrl(endPoint),headers: {
      "Content-Type" : "application/json",
      "Authorization": "Bearer $token",
    });
    return response.body ;
  }
  static  Future <void>  storeToken (String token)async{
    await storage.write(key: "access", value: token);
  }
  static  Future <void>  storeRefreshToken (String token)async{
    await storage.write(key: "refresh", value: token);
  }
  static Future  <String?>getToken () async {
   return await storage.read(key: "access");
  }
  static Future  <String?>getRefreshToken () async {
    return await storage.read(key: "refresh");
  }

}