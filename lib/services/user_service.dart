   // Calling Protect API

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'auth_service.dart';


class UserService{
    final auth = AuthService();

        Future<void> getProfile()async{
            final token = await auth.getToken();

              final respone = await http.get(
                  Uri.parse("http://10.0.2.2:8000/api/profile/"), 


                  headers: {
                      "Authorization" : "Bearer $token",
                  }
              );

              print(jsonDecode(respone.body));

                 // JsonEncoded -> convert object -> json
                 // JsonDecoded -> convert json -> object


                        // Logout
                    await auth.logout();
        }



}