// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../login_page.dart';
//
//
//
// void main() {
//   runApp(const std_changepwd());
// }
//
// class std_changepwd extends StatelessWidget {
//   const std_changepwd({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ChangePassword',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const std_changepwdPage(title: 'ChangePassword'),
//     );
//   }
// }
//
// class std_changepwdPage extends StatefulWidget {
//   const std_changepwdPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<std_changepwdPage> createState() => cstd_changepwdPageState();
// }
//
// class cstd_changepwdPageState extends State<std_changepwdPage> {
//   @override
//   Widget build(BuildContext context) {
//     TextEditingController oldpasswordController = new TextEditingController();
//     TextEditingController newpasswordController = new TextEditingController();
//     TextEditingController confirmpasswordController =new TextEditingController();
//
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
//       child: Scaffold(
//
//         body: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: oldpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("Old Password"),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: newpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("New Password"),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: TextField(
//                   controller: confirmpasswordController,
//                   decoration: InputDecoration(
//                     border: OutlineInputBorder(),
//                     label: Text("Confirm Password"),
//                   ),
//                 ),
//               ),
//
//               ElevatedButton(
//                 onPressed: () async {
//                   String oldp = oldpasswordController.text.toString();
//                   String newp = newpasswordController.text.toString();
//                   String cnfrmp = confirmpasswordController.text.toString();
//
//                   SharedPreferences sh = await SharedPreferences.getInstance();
//                   String url = sh.getString('url').toString();
//                   String lid = sh.getString('lid').toString();
//                   print(lid);
//
//                   final urls = Uri.parse('$url/user_changepassword/');
//                   try {
//                     final response = await http.post(
//                       urls,
//                       body: {
//                         'oldpassword': oldp,
//                         'newpassword': newp,
//                         'confirmpassword': cnfrmp,
//                         'lid': lid,
//                       },
//                     );
//                     if (response.statusCode == 200) {
//                       String status = jsonDecode(response.body)['status'];
//                       if (status == 'ok') {
//                         Fluttertoast.showToast(
//                           msg: 'Password Changed Successfully',
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MyLoginPage(title: 'Login'),
//                           ),
//                         );
//                       } else {
//                         Fluttertoast.showToast(msg: 'Incorrect Password');
//                       }
//                     } else {
//                       Fluttertoast.showToast(msg: 'Network Error');
//                     }
//                   } catch (e) {
//                     Fluttertoast.showToast(msg: e.toString());
//                   }
//                 },
//                 child: Text("ChangePassword"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/services.dart';

import '../login_page.dart';

void main() {
  runApp(const std_changepwd());
}

class std_changepwd extends StatelessWidget {
  const std_changepwd({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Change Password',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const std_changepwdPage(title: 'Security'),
    );
  }
}

class std_changepwdPage extends StatefulWidget {
  const std_changepwdPage({super.key, required this.title});

  final String title;

  @override
  State<std_changepwdPage> createState() => cstd_changepwdPageState();
}

class cstd_changepwdPageState extends State<std_changepwdPage> {
  final TextEditingController oldpasswordController = TextEditingController();
  final TextEditingController newpasswordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();

  bool _isLoading = false;
  bool _showOldPassword = false;
  bool _showNewPassword = false;
  bool _showConfirmPassword = false;

  // Password validation regex
  final RegExp passwordRegex = RegExp(
      r'^(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$'
  );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.black,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A0F),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: <Widget>[
                // Header with Back Button
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.blue.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_back_rounded, size: 24),
                          color: Colors.white,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withOpacity(0.5),
                            padding: const EdgeInsets.all(8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const Spacer(),
                      if (_isLoading)
                        Container(
                          padding: const EdgeInsets.all(8),
                          child: const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // Security Icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.withOpacity(0.1),
                        Colors.purple.withOpacity(0.1),
                      ],
                    ),
                    border: Border.all(
                      color: Colors.blue.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    size: 60,
                    color: Colors.blue,
                  ),
                ),

                const SizedBox(height: 40),

                // Password Requirements
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.blue.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PASSWORD REQUIREMENTS',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.0,
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildRequirement('At least 8 characters', newpasswordController.text.length >= 8),
                      _buildRequirement('One uppercase letter', RegExp(r'[A-Z]').hasMatch(newpasswordController.text)),
                      _buildRequirement('One special character', RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(newpasswordController.text)),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Password Fields
                Column(
                  children: [
                    // Old Password
                    _buildPasswordField(
                      controller: oldpasswordController,
                      label: 'CURRENT PASSWORD',
                      hint: 'Enter your current password',
                      showPassword: _showOldPassword,
                      onToggleVisibility: () {
                        setState(() {
                          _showOldPassword = !_showOldPassword;
                        });
                      },
                    ),
                    const SizedBox(height: 20),

                    // New Password
                    _buildPasswordField(
                      controller: newpasswordController,
                      label: 'NEW PASSWORD',
                      hint: 'Enter new password',
                      showPassword: _showNewPassword,
                      onToggleVisibility: () {
                        setState(() {
                          _showNewPassword = !_showNewPassword;
                        });
                      },
                    ),
                    const SizedBox(height: 20),

                    // Confirm Password
                    _buildPasswordField(
                      controller: confirmpasswordController,
                      label: 'CONFIRM PASSWORD',
                      hint: 'Re-enter new password',
                      showPassword: _showConfirmPassword,
                      onToggleVisibility: () {
                        setState(() {
                          _showConfirmPassword = !_showConfirmPassword;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.shade600.withOpacity(0.9),
                        Colors.purple.shade600.withOpacity(0.9),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _changePassword,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.lock_reset_rounded, size: 22),
                        const SizedBox(width: 12),
                        Text(
                          'UPDATE PASSWORD',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Cancel Button
                Center(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15),
                    ),
                    child: const Text(
                      'CANCEL',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRequirement(String text, bool isMet) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isMet ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              border: Border.all(
                color: isMet ? Colors.green : Colors.red,
                width: 1.5,
              ),
            ),
            child: Center(
              child: Icon(
                isMet ? Icons.check : Icons.close,
                size: 12,
                color: isMet ? Colors.green : Colors.red,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              color: isMet ? Colors.green : Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool showPassword,
    required VoidCallback onToggleVisibility,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: !showPassword,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.grey.shade400,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.0,
          ),
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          prefixIcon: Container(
            margin: const EdgeInsets.only(left: 15, right: 10),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.blue.withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.lock_rounded,
                color: Colors.blue,
                size: 22,
              ),
            ),
          ),
          suffixIcon: IconButton(
            onPressed: onToggleVisibility,
            icon: Icon(
              showPassword ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
          ),
          border: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.blue.withOpacity(0.5),
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
        ),
        cursorColor: Colors.blue,
        onChanged: (value) {
          setState(() {});
        },
      ),
    );
  }

  Future<void> _changePassword() async {
    if (_validateForm()) {
      setState(() {
        _isLoading = true;
      });

      String oldp = oldpasswordController.text.trim();
      String newp = newpasswordController.text.trim();
      String cnfrmp = confirmpasswordController.text.trim();

      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();

      final urls = Uri.parse('$url/user_changepassword/');
      try {
        final response = await http.post(
          urls,
          body: {
            'oldpassword': oldp,
            'newpassword': newp,
            'confirmpassword': cnfrmp,
            'lid': lid,
          },
        );

        if (response.statusCode == 200) {
          String status = jsonDecode(response.body)['status'];
          if (status == 'ok') {
            Fluttertoast.showToast(
              msg: 'Password Changed Successfully',
              backgroundColor: Colors.green,
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
            );
            await Future.delayed(const Duration(seconds: 1));
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => MyLoginPage(title: 'Login'),
              ),
            );
          } else {
            Fluttertoast.showToast(
              msg: 'Incorrect current password',
              backgroundColor: Colors.red,
              textColor: Colors.white,
              gravity: ToastGravity.CENTER,
            );
          }
        } else {
          Fluttertoast.showToast(
            msg: 'Network Error',
            backgroundColor: Colors.red,
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
          );
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: e.toString(),
          backgroundColor: Colors.red,
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  bool _validateForm() {
    // Check if old password is empty
    if (oldpasswordController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter your current password',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    // Check if new password is empty
    if (newpasswordController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter new password',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    // Check password requirements
    if (newpasswordController.text.length < 8) {
      Fluttertoast.showToast(
        msg: 'Password must be at least 8 characters long',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    if (!RegExp(r'[A-Z]').hasMatch(newpasswordController.text)) {
      Fluttertoast.showToast(
        msg: 'Password must contain at least one uppercase letter',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(newpasswordController.text)) {
      Fluttertoast.showToast(
        msg: 'Password must contain at least one special character',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    // Check if passwords match
    if (newpasswordController.text != confirmpasswordController.text) {
      Fluttertoast.showToast(
        msg: 'New password and confirm password do not match',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    // Check if new password is same as old
    if (oldpasswordController.text == newpasswordController.text) {
      Fluttertoast.showToast(
        msg: 'New password cannot be same as old password',
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
      return false;
    }

    return true;
  }
}