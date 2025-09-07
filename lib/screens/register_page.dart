import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback onLoginTap; // To navigate back to login

  const RegisterPage({super.key, required this.onLoginTap});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _isLoading = false;

  Future<void> registerUser() async {
    if (_nameCtrl.text.trim().isEmpty ||
        _emailCtrl.text.trim().isEmpty ||
        _passwordCtrl.text.trim().isEmpty) {
      _showMessage('All fields are required', isError: true);
      return;
    }

    if (_passwordCtrl.text != _confirmCtrl.text) {
      _showMessage("Passwords don't match", isError: true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
      );

      _showMessage("Registration Successful!", isError: false);
    } on FirebaseAuthException catch (e) {
      String msg = 'Registration failed';
      if (e.code == 'email-already-in-use') {
        msg = 'Email already in use';
      } else if (e.code == 'invalid-email') {
        msg = 'Invalid email';
      } else if (e.code == 'weak-password') {
        msg = 'Weak password';
      }

      _showMessage(msg, isError: true);
    }

    setState(() => _isLoading = false);
  }

  void _showMessage(String msg, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xFF101820),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.jpg', // <-- Replace with your image path
              fit: BoxFit.cover,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInDown(
                    child: Text(
                      "Create Account",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),

                  FadeInUp(
                    delay: Duration(milliseconds: 300),
                    child: Column(
                      children: [
                        _buildInputField(
                          controller: _nameCtrl,
                          hint: 'Full Name',
                          icon: Icons.person,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          controller: _emailCtrl,
                          hint: 'Email Address',
                          icon: Icons.email,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          controller: _passwordCtrl,
                          hint: 'Password',
                          icon: Icons.lock,
                          isObscure: true,
                        ),
                        SizedBox(height: 16),
                        _buildInputField(
                          controller: _confirmCtrl,
                          hint: 'Confirm Password',
                          icon: Icons.lock_outline,
                          isObscure: true,
                        ),
                        SizedBox(height: 30),

                        ElevatedButton(
                          onPressed: _isLoading ? null : registerUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            minimumSize: Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: _isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text(
                                  "Register",
                                  style: TextStyle(fontSize: 18),
                                ),
                        ),

                        SizedBox(height: 20),

                        TextButton(
                          onPressed: widget.onLoginTap,
                          child: Text(
                            "Already have an account? Login",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isObscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isObscure,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white60),
        filled: true,
        fillColor: Colors.white10,
        prefixIcon: Icon(icon, color: Colors.white70),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
