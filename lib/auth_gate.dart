import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:dictionary/home.dart';

class AuthGate extends StatefulWidget {
  final bool isDark;
  final Function(bool) onToggle;

  const AuthGate({super.key, required this.isDark, required this.onToggle});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final LocalAuthentication auth = LocalAuthentication();
  bool isAuthenticating = true;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    authenticateUser();
  }

  Future<void> authenticateUser() async {
    try {
      bool canCheck = await auth.canCheckBiometrics;
      bool isSupported = await auth.isDeviceSupported();

      print("Can check biometrics: $canCheck, Is supported: $isSupported");

      if (!canCheck || !isSupported) {
        setState(() {
          isAuthenticating = false;
          errorMessage = "Biometric not supported on this device.";
        });
        return;
      }

      bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to access your notes',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true, // Optional: you can try false too
        ),
      );

      if (didAuthenticate && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => Home(onToggle: widget.onToggle),
          ),
        );
      } else {
        setState(() {
          isAuthenticating = false;
          errorMessage = "Authentication failed. Try again.";
        });
      }
    } catch (e) {
      print("Authentication error: $e");
      setState(() {
        isAuthenticating = false;
        errorMessage = "Error: ${e.toString()}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.isDark ? Colors.black : Colors.white,
      body: Center(
        child: isAuthenticating
            ? const CircularProgressIndicator(
              color: Colors.greenAccent,
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.fingerprint, size: 50, color: Colors.grey),
            const SizedBox(height: 16),
            Center(child: Text(errorMessage, style: const TextStyle(fontSize: 16))),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isAuthenticating = true;
                  errorMessage = "";
                });
                authenticateUser();
              },
              child: const Text("Retry"),
            )
          ],
        ),
      ),
    );
  }
}
