import 'package:easacc_task/services/auth-service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  static const String routeName="/";

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 24),
              Text('Easacc', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700), textAlign: TextAlign.center),
              Spacer(),
              ElevatedButton.icon(
                icon: Image.asset('assets/images/Facebook_Logo.png', height: 20),
                label: Text('Facebook Login'),
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF1877F2), padding: EdgeInsets.symmetric(vertical: 14)),
                onPressed: () async {
                  try {
                    await auth.signInWithFacebook();
                    Navigator.pushReplacementNamed(context, '/settings');
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Facebook login failed')));
                  }
                },
              ),
              SizedBox(height: 12),
              OutlinedButton.icon(
                icon: Image.asset('assets/images/google_icon.png', height: 20),
                label: Text('Google Login'),
                style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 14)),
                onPressed: () async {
                  try {
                    await auth.signInWithGoogle();
                    if (auth.googleUser != null) {

                      Navigator.pushReplacementNamed(context, '/settings');
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Google login failed')));
                  }
                },
                  ),              Spacer(flex: 2),
              TextButton(
                onPressed: () {},
                child: Text("Don't have an account? Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
