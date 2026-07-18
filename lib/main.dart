   // Flutter Can connect with Django such as
          // - REST API
          // - Json data
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

    // getProduct
      Future<void> getProducts()async{
            final respone = await http.get(
              Uri.parse(("http://127.0.0.1:8000/api/products/"))

            );

            // checking status code
        if(respone.statusCode == 200){
              final data = jsonDecode(respone.body);

                print(data);
        }

      }