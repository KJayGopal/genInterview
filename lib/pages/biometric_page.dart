import 'package:flutter/material.dart';
import 'package:gen_interview/Auth/local_authService.dart';
import 'package:gen_interview/home_page.dart';

class BiometricGate extends StatefulWidget {
  const BiometricGate({super.key});

  @override
  State<BiometricGate> createState() => _BiometricGateState();
}

class _BiometricGateState extends State<BiometricGate> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    authenticate();
  }

  Future<void> authenticate() async {
    bool isAuthenticated = await LocalAuthService.authenticate();

    if (!mounted) return;

    if (isAuthenticated) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Authentication Failed")));

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(
                onPressed: () {
                  Future.delayed(Duration(milliseconds: 500), () {
                    authenticate();
                  });
                },

                child: const Text("Retry Authentication"),
              ),
      ),
    );
  }
}
