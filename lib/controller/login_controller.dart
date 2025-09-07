import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  final usernameController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;

  RxBool loading = false.obs;
  RxString errorMessage = ''.obs;

  void loginApi() async {
    loading.value = true;
    try {
      final response = await http.post(
        Uri.parse('https://api.wediscount.org/api/v1/Login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'userName': usernameController.value.text,
          'password': passwordController.value.text,
        }),
      );
      //var data = jsonDecode(response.body);
      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        loading.value = false;
        Get.snackbar('Login Successful', 'Congratulations');
      } else {
        loading.value = false;
        Get.snackbar('Login Failed', 'Invalid credentials');
      }
    } catch (e) {
      loading.value = false;
      errorMessage.value = e.toString();
      Get.snackbar('Exception', errorMessage.value);
    }
  }
}

// below code is written using chatgpt by following the dubug console error finding but this showing login email or password is wrong!

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class LoginController extends GetxController {
//   final usernameController = TextEditingController().obs;
//   final passwordController = TextEditingController().obs;

//   RxBool loading = false.obs;
//   RxString errorMessage = ''.obs;

//   Future<void> loginApi() async {
//     loading.value = true;
//     try {
//       final response = await http.post(
//         Uri.parse('https://api.wediscount.org/api/v1/Login'),
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'userName': usernameController.value.text,
//           'password': passwordController.value.text,
//         }),
//       );

//       print("Status Code: ${response.statusCode}");
//       print("Response Body: ${response.body}");

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);

//         // Check if login was successful
//         if (data['isSuccessful'] == true && data['user'] != null) {
//           loading.value = false;
//           final userName = data['user']['userName'] ?? 'User';
//           Get.snackbar('Login Successful', 'Welcome $userName');
//         } else {
//           loading.value = false;
//           final message = data['message'] ?? 'Invalid credentials';
//           Get.snackbar('Login Failed', message);
//         }
//       } else {
//         loading.value = false;
//         Get.snackbar('Login Failed', 'Server error: ${response.statusCode}');
//       }
//     } catch (e) {
//       loading.value = false;
//       errorMessage.value = e.toString();
//       Get.snackbar('Exception', errorMessage.value);
//     }
//   }
// }
