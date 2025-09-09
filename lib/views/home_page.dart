import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login_api/controller/login_controller.dart';

class HomePage extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login API with GetX'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: controller.usernameController.value,
              decoration: const InputDecoration(
                hintText: 'Username',
              ),
            ),
            TextFormField(
              controller: controller.passwordController.value,
              decoration: const InputDecoration(
                hintText: 'Password',
              ),
            ),
            const SizedBox(height: 50),
            Obx(() {
              return InkWell(
                onTap: controller.isLoading.value ? null : controller.loginApi,
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : Container(
                        height: 45,
                        color: Colors.grey[700],
                        child: const Center(
                          child: Text(
                            'Login',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
