   // Create Authentication Auth service
// install package
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:http/http.dart'as http;


class AuthService{
            // store urls link
      static const String baseUrl = "http://10.151.232.130";

          // store fluttersecurestorage
        final storage = FlutterSecureStorage();

      // create token storage / login
      Future<bool> login(String username, String password)async{
          final respone = await http.post(
            Uri.parse("$baseUrl/api/token/"),

            headers: {
                "Content-Type" : "application/json"
            },

            body: jsonEncode({
              "username" : username,
              "password" : password,
            }),
          );


            // Checking status code
        if(respone.statusCode == 200){
              final data = jsonDecode(respone.body);


      // write into storage token
          await storage.write(
            key: "access", 
            value: data["access"],
          );

          await storage.write(
            key: "access",
             value: data["access"],
             );

            await storage.write(
              key: "refresh", 
              value: data["refresh"]
              );

              return true;
        
        }

          return false;
      }
          
        // Display token storage
        Future<String?> getToken()async{
            return await storage.read(key: "access");
        }

        Future<void> logout()async{
            await storage.deleteAll();
        }


}

