// import 'dart:convert';
// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:image_picker/image_picker.dart';
// import 'login_page.dart';
//
//
//
// class AppColors {
//   static const Color primaryBlue = Color(0xFF1453AE);
//   static const Color accentGreen = Color(0xFF34D399);
//   static const Color backgroundLight = Color(0xFFF7F7F7);
// }
//
// class RegisterPage extends StatefulWidget {
//   const RegisterPage({super.key});
//
//   @override
//   State<RegisterPage> createState() => reg_CurrentStdState();
// }
//
// class reg_CurrentStdState extends State<RegisterPage> {
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _placeController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _cpasswordController = TextEditingController();
//   File? _selectedImage;
//
//   Future<void> _chooseImage() async {
//     try {
//       final ImagePicker picker = ImagePicker();
//       final XFile? pickedFile = await picker.pickImage(
//         source: ImageSource.gallery,
//         maxWidth: 800,
//         maxHeight: 800,
//         imageQuality: 80,
//       );
//
//       if (pickedFile != null) {
//         setState(() {
//           _selectedImage = File(pickedFile.path);
//         });
//       } else {
//         Fluttertoast.showToast(msg: "No image selected");
//       }
//     } catch (e) {
//       print("Image picker error: $e");
//       Fluttertoast.showToast(msg: "Failed to pick image: $e");
//     }
//   }
//
//   Future<void> _sendData() async {
//     if (_formKey.currentState!.validate()) {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String? url = sh.getString('url');
//
//       if (url == null) {
//         Fluttertoast.showToast(msg: "Server URL not found.");
//         return;
//       }
//
//       final uri = Uri.parse('$url/user_register/');
//       var request = http.MultipartRequest('POST', uri);
//
//       request.fields['name'] = _nameController.text;
//       request.fields['email'] = _emailController.text;
//       request.fields['place'] = _placeController.text;
//       request.fields['phone'] = _phoneController.text;
//       request.fields['password'] = _passwordController.text;
//       request.fields['cpassword'] = _cpasswordController.text;
//
//       if (_selectedImage != null) {
//         if (await _selectedImage!.exists()) {
//           request.files.add(
//             await http.MultipartFile.fromPath(
//               'photo',
//               _selectedImage!.path,
//               filename: 'user_photo${DateTime.now().millisecondsSinceEpoch}.jpg',
//             ),
//           );
//         } else {
//           Fluttertoast.showToast(msg: "Selected image file not found");
//         }
//       }
//
//
//       try {
//         var response = await request.send();
//         var respStr = await response.stream.bytesToString();
//         var data = jsonDecode(respStr);
//
//         if (response.statusCode == 200 && data['status'] == 'ok') {
//           Fluttertoast.showToast(msg: data['message']);
//           Navigator.pushReplacement(
//             context,
//             MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
//           );
//         } else {
//           Fluttertoast.showToast(msg: data['message'] ?? "Unexpected response");
//         }
//
//
//       } catch (e) {
//         Fluttertoast.showToast(msg: "Network Error: $e");
//       }
//     } else {
//       Fluttertoast.showToast(msg: "Please fix errors in the form");
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     const OutlineInputBorder focusedBorder = OutlineInputBorder(
//       borderRadius: BorderRadius.all(Radius.circular(10.0)),
//       borderSide: BorderSide(color: AppColors.accentGreen, width: 2.5),
//     );
//
//     const OutlineInputBorder defaultBorder = OutlineInputBorder(
//       borderRadius: BorderRadius.all(Radius.circular(10.0)),
//       borderSide: BorderSide(color: AppColors.primaryBlue, width: 1.5),
//     );
//
//     InputDecoration _buildInputDecoration(String label) {
//       return InputDecoration(
//         labelText: label,
//         labelStyle: const TextStyle(color: AppColors.primaryBlue),
//         border: defaultBorder,
//         enabledBorder: defaultBorder,
//         focusedBorder: focusedBorder,
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding:
//         const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       );
//     }
//
//     return WillPopScope(
//       onWillPop: () async {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
//         );
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: AppColors.backgroundLight,
//         appBar: AppBar(
//           title: const Text('New User Registration'),
//           centerTitle: true,
//           backgroundColor: AppColors.primaryBlue,
//           foregroundColor: Colors.white,
//           elevation: 5,
//         ),
//         body: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 ElevatedButton(
//                   onPressed: _chooseImage,
//                   child: const Text("Add Photo"),
//                 ),
//                 if (_selectedImage != null)
//                   Image.file(
//                     _selectedImage!,
//                     width: 100,
//                     height: 100,
//                     fit: BoxFit.cover,
//                   ),
//
//
//                 TextFormField(
//                   controller: _nameController,
//                   decoration: _buildInputDecoration('Full Name'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Name is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//                 TextFormField(
//                   controller: _placeController,
//                   decoration: _buildInputDecoration('Department'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Department is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 15),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _buildInputDecoration('Phone Number'),
//                   keyboardType: TextInputType.phone,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Phone number is required';
//                     }
//                     if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                       return 'Enter a valid 10-digit phone number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _emailController,
//                   decoration: _buildInputDecoration('Email'),
//                   keyboardType: TextInputType.emailAddress,
//                   validator: (value) {
//                     if (value == null || value.trim().isEmpty) {
//                       return 'Email is required';
//                     }
//                     if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
//                       return 'Enter a valid email';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 15),
//
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: true,
//                   decoration: _buildInputDecoration('Password'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Password is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 30),
//                 TextFormField(
//                   controller: _cpasswordController,
//                   obscureText: true,
//                   decoration: _buildInputDecoration('Password'),
//                   validator: (value) => value == null || value.trim().isEmpty
//                       ? 'Password is required'
//                       : null,
//                 ),
//                 SizedBox(height: 20,),
//
//                 ElevatedButton(
//                   onPressed: _sendData,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.accentGreen,
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     textStyle: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold),
//                     elevation: 5,
//                     minimumSize: const Size.fromHeight(50),
//                   ),
//                   child: const Text("Register Account"),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => reg_CurrentStdState();
}

class reg_CurrentStdState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _cpasswordController = TextEditingController();
  File? _selectedImage;
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Validation regex patterns
  final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  final RegExp phoneRegex = RegExp(r'^[6-9][0-9]{9}$');
  final RegExp passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$');

  Future<void> _chooseImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 80,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
      } else {
        Fluttertoast.showToast(
          msg: "No image selected",
          backgroundColor: Colors.orange,
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
        );
      }
    } catch (e) {
      print("Image picker error: $e");
      Fluttertoast.showToast(
        msg: "Failed to pick image",
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
    }
  }

  Future<void> _sendData() async {
    if (_formKey.currentState!.validate()) {
      if (_passwordController.text != _cpasswordController.text) {
        Fluttertoast.showToast(
          msg: "Passwords do not match",
          backgroundColor: Colors.red,
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      SharedPreferences sh = await SharedPreferences.getInstance();
      String? url = sh.getString('url');

      if (url == null) {
        Fluttertoast.showToast(
          msg: "Server URL not found.",
          backgroundColor: Colors.red,
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final uri = Uri.parse('$url/user_register/');
      var request = http.MultipartRequest('POST', uri);

      request.fields['name'] = _nameController.text.trim();
      request.fields['email'] = _emailController.text.trim();
      request.fields['place'] = _placeController.text.trim();
      request.fields['phone'] = _phoneController.text.trim();
      request.fields['password'] = _passwordController.text.trim();
      request.fields['cpassword'] = _cpasswordController.text.trim();

      if (_selectedImage != null) {
        if (await _selectedImage!.exists()) {
          request.files.add(
            await http.MultipartFile.fromPath(
              'photo',
              _selectedImage!.path,
              filename: 'user_photo${DateTime.now().millisecondsSinceEpoch}.jpg',
            ),
          );
        } else {
          Fluttertoast.showToast(
            msg: "Selected image file not found",
            backgroundColor: Colors.red,
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
          );
        }
      }

      try {
        var response = await request.send();
        var respStr = await response.stream.bytesToString();
        var data = jsonDecode(respStr);

        if (response.statusCode == 200 && data['status'] == 'ok') {
          Fluttertoast.showToast(
            msg: data['message'],
            backgroundColor: Colors.green,
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
          );
        } else {
          Fluttertoast.showToast(
            msg: data['message'] ?? "Registration failed",
            backgroundColor: Colors.red,
            textColor: Colors.white,
            gravity: ToastGravity.CENTER,
          );
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: "Network Error: $e",
          backgroundColor: Colors.red,
          textColor: Colors.white,
          gravity: ToastGravity.CENTER,
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      Fluttertoast.showToast(
        msg: "Please fix errors in the form",
        backgroundColor: Colors.red,
        textColor: Colors.white,
        gravity: ToastGravity.CENTER,
      );
    }
  }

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
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Header with Back Button
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.cyan.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
                            );
                          },
                          icon: const Icon(Icons.arrow_back_rounded, size: 24),
                          color: Colors.white,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withOpacity(0.5),
                            padding: const EdgeInsets.all(8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Text(
                        'CREATE ACCOUNT',
                        style: TextStyle(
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
                              color: Colors.cyan,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Profile Image Section
                GestureDetector(
                  onTap: _chooseImage,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.cyan.withOpacity(0.2),
                          Colors.transparent,
                        ],
                      ),
                      border: Border.all(
                        color: Colors.cyan.withOpacity(0.4),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.cyan.withOpacity(0.1),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _selectedImage != null
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(60),
                          child: Image.file(
                            _selectedImage!,
                            width: 110,
                            height: 110,
                            fit: BoxFit.cover,
                          ),
                        )
                            : const Icon(
                          Icons.person_add_rounded,
                          size: 50,
                          color: Colors.cyan,
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.cyan.withOpacity(0.9),
                              border: Border.all(
                                color: Colors.white,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Password Requirements




                // Registration Form
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Name Field
                      _buildTextField(
                        controller: _nameController,
                        label: 'FULL NAME',
                        hint: 'Enter your full name',
                        icon: Icons.person_rounded,
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 20),

                      // Department Field
                      _buildTextField(
                        controller: _placeController,
                        label: 'DEPARTMENT / PLACE',
                        hint: 'Enter your department or location',
                        icon: Icons.location_on_rounded,
                        color: Colors.green,
                      ),
                      const SizedBox(height: 20),

                      // Phone Field
                      _buildTextField(
                        controller: _phoneController,
                        label: 'PHONE NUMBER',
                        hint: 'Enter 10-digit mobile number',
                        icon: Icons.phone_rounded,
                        color: Colors.orange,
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Phone number is required';
                          }
                          if (!phoneRegex.hasMatch(value.trim())) {
                            return 'Enter valid 10-digit number starting with 6,7,8,9';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Email Field
                      _buildTextField(
                        controller: _emailController,
                        label: 'EMAIL ADDRESS',
                        hint: 'Enter your email address',
                        icon: Icons.email_rounded,
                        color: Colors.purple,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Email is required';
                          }
                          if (!emailRegex.hasMatch(value.trim())) {
                            return 'Enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Password Field
                      _buildPasswordField(
                        controller: _passwordController,
                        label: 'PASSWORD',
                        hint: 'Create a strong password',
                        icon: Icons.lock_rounded,
                        color: Colors.cyan,
                        obscureText: _obscurePassword,
                        onToggleVisibility: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Password is required';
                          }
                          if (value.length < 8) {
                            return 'Password must be at least 8 characters';
                          }
                          if (!RegExp(r'[A-Z]').hasMatch(value)) {
                            return 'Password must contain at least one uppercase letter';
                          }
                          if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                            return 'Password must contain at least one special character';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Confirm Password Field
                      _buildPasswordField(
                        controller: _cpasswordController,
                        label: 'CONFIRM PASSWORD',
                        hint: 'Re-enter your password',
                        icon: Icons.lock_reset_rounded,
                        color: Colors.teal,
                        obscureText: _obscureConfirmPassword,
                        onToggleVisibility: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // Register Button
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      colors: [
                        Colors.cyan.shade600.withOpacity(0.9),
                        Colors.blue.shade600.withOpacity(0.9),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyan.withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _sendData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      minimumSize: const Size(double.infinity, 60),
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
                        const Icon(Icons.app_registration_rounded, size: 22),
                        const SizedBox(width: 12),
                        Text(
                          'CREATE ACCOUNT',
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

                // Login Link
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.grey.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account? ",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                      GestureDetector(
                        onTap: _isLoading
                            ? null
                            : () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const MyLoginPage(title: '')),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              colors: [
                                Colors.green.withOpacity(0.2),
                                Colors.cyan.withOpacity(0.2),
                              ],
                            ),
                            border: Border.all(
                              color: Colors.green.withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.login_rounded,
                                size: 16,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "LOGIN HERE",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.green,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 50),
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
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
            color: color.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        keyboardType: keyboardType,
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
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: color.withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Icon(
                icon,
                color: color,
                size: 22,
              ),
            ),
          ),
          border: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: color.withOpacity(0.5),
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
        cursorColor: color,
        validator: validator,
        onChanged: (value) {
          setState(() {});
        },
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    required bool obscureText,
    required VoidCallback onToggleVisibility,
    String? Function(String?)? validator,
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
            color: color.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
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
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: color.withOpacity(0.3),
                  width: 1.5,
                ),
              ),
              child: Icon(
                icon,
                color: color,
                size: 22,
              ),
            ),
          ),
          suffixIcon: IconButton(
            onPressed: onToggleVisibility,
            icon: Icon(
              obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
              color: Colors.grey,
            ),
          ),
          border: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: color.withOpacity(0.5),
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
        cursorColor: color,
        validator: validator,
        onChanged: (value) {
          setState(() {});
        },
      ),
    );
  }
}