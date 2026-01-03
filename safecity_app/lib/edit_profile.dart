// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:safecity_app/home.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'package:fluttertoast/fluttertoast.dart';
//
// class EditprofilePage extends StatefulWidget {
//   const EditprofilePage({Key? key}) : super(key: key);
//
//   @override
//   State<EditprofilePage> createState() => _MyEditState();
// }
//
// class _MyEditState extends State<EditprofilePage> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController placeController = TextEditingController();
//   TextEditingController phoneController = TextEditingController();
//   File? _imageFile;
//   String photo_ = "";
//   String img_url_ = "";
//
//   @override
//   void initState() {
//     super.initState();
//     _loadProfileDetails();
//   }
//
//
//   String _buildImageUrl() {
//     if (photo_.isEmpty) return '';
//     if (photo_.startsWith('http')) return photo_;
//     if (img_url_.endsWith('/') && photo_.startsWith('/')) {
//       return "${img_url_}${photo_.substring(1)}";
//     } else if (!img_url_.endsWith('/') && !photo_.startsWith('/')) {
//       return "$img_url_/$photo_";
//     } else {
//       return "$img_url_$photo_";
//     }
//   }
//
//   Future<void> _pickImage() async {
//     final picker = ImagePicker();
//     final picked = await picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() {
//         _imageFile = File(picked.path);
//       });
//     }
//   }
//
//   Future<void> _loadProfileDetails() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//     String img_url = sh.getString('img_url') ?? '';
//
//     setState(() {
//       img_url_ = img_url;
//     });
//
//     var res = await http.post(
//       Uri.parse('$urls/user_profileviewforedit/'),
//       body: {'lid': lid},
//     );
//
//     var jsonData = json.decode(res.body);
//     if (jsonData['status'] == 'ok') {
//       setState(() {
//         nameController.text = jsonData['name'];
//         placeController.text = jsonData['place'];
//         emailController.text = jsonData['email'];
//         phoneController.text = jsonData['phone'];
//         photo_ = jsonData['photo'] ?? '';
//
//       });
//     } else {
//       Fluttertoast.showToast(msg: 'Failed to load profile.');
//     }
//   }
//
//   Future<void> _updateProfile() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String urls = sh.getString('url') ?? '';
//     String lid = sh.getString('lid') ?? '';
//
//     try {
//       var request =
//       http.MultipartRequest('POST', Uri.parse('$urls/user_editprofile/'));
//       request.fields['lid'] = lid;
//       request.fields['name'] = nameController.text;
//       request.fields['place'] = placeController.text;
//       request.fields['email'] = emailController.text;
//       request.fields['phone'] = phoneController.text;
//       if (_imageFile != null) {
//         request.files
//             .add(await http.MultipartFile.fromPath('photo', _imageFile!.path));
//       }
//
//       var response = await request.send();
//       var res = await http.Response.fromStream(response);
//       var jsonData = json.decode(res.body);
//
//       if (jsonData['status'] == 'ok') {
//         Fluttertoast.showToast(msg: jsonData['message']);
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const HomePage()),
//         );
//       } else {
//         Fluttertoast.showToast(msg: 'Update failed. Try again.');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: 'Error: $e');
//       print('Update error: $e');
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     String finalImageUrl = _buildImageUrl();
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Edit Profile'),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             Center(
//               child: GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 70,
//                   backgroundColor: Colors.grey[300],
//                   backgroundImage: _imageFile != null
//                       ? FileImage(_imageFile!)
//                       : (finalImageUrl.isNotEmpty
//                       ? NetworkImage(finalImageUrl) as ImageProvider
//                       : const AssetImage('assets/person.png')),
//                   child: Align(
//                     alignment: Alignment.bottomRight,
//                     child: Container(
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.blue,
//                       ),
//                       padding: const EdgeInsets.all(5),
//                       child: const Icon(
//                         Icons.edit,
//                         color: Colors.white,
//                         size: 20,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: 'Name'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: placeController,
//               decoration: const InputDecoration(labelText: 'Place'),
//             ),
//             const SizedBox(height: 10),
//             TextField(
//               controller: emailController,
//               decoration: const InputDecoration(labelText: 'Email'),
//             ),
//             TextField(
//               controller: phoneController,
//               decoration: const InputDecoration(labelText: 'Phone'),
//               keyboardType: TextInputType.number,
//             ),
//             const SizedBox(height: 25),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: _updateProfile,
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   backgroundColor: Colors.blue,
//                 ),
//                 child: const Text(
//                   'Save Changes',
//                   style: TextStyle(color: Colors.white, fontSize: 16),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:safecity_app/home.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/services.dart';

class EditprofilePage extends StatefulWidget {
  const EditprofilePage({Key? key}) : super(key: key);

  @override
  State<EditprofilePage> createState() => _MyEditState();
}

class _MyEditState extends State<EditprofilePage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  File? _imageFile;
  String photo_ = "";
  String img_url_ = "";
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadProfileDetails();
  }

  String _buildImageUrl() {
    if (photo_.isEmpty) return '';
    if (photo_.startsWith('http')) return photo_;
    if (img_url_.endsWith('/') && photo_.startsWith('/')) {
      return "${img_url_}${photo_.substring(1)}";
    } else if (!img_url_.endsWith('/') && !photo_.startsWith('/')) {
      return "$img_url_/$photo_";
    } else {
      return "$img_url_$photo_";
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  Future<void> _loadProfileDetails() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    String urls = sh.getString('url') ?? '';
    String lid = sh.getString('lid') ?? '';
    String img_url = sh.getString('img_url') ?? '';

    setState(() {
      img_url_ = img_url;
    });

    var res = await http.post(
      Uri.parse('$urls/user_profileviewforedit/'),
      body: {'lid': lid},
    );

    var jsonData = json.decode(res.body);
    if (jsonData['status'] == 'ok') {
      setState(() {
        nameController.text = jsonData['name'];
        placeController.text = jsonData['place'];
        emailController.text = jsonData['email'];
        phoneController.text = jsonData['phone'];
        photo_ = jsonData['photo'] ?? '';
      });
    } else {
      Fluttertoast.showToast(msg: 'Failed to load profile.');
    }
  }

  Future<void> _updateProfile() async {
    if (_validateForm()) {
      setState(() {
        _isLoading = true;
      });

      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';

      try {
        var request =
            http.MultipartRequest('POST', Uri.parse('$urls/user_editprofile/'));
        request.fields['lid'] = lid;
        request.fields['name'] = nameController.text.trim();
        request.fields['place'] = placeController.text.trim();
        request.fields['email'] = emailController.text.trim();
        request.fields['phone'] = phoneController.text.trim();

        if (_imageFile != null) {
          request.files.add(
              await http.MultipartFile.fromPath('photo', _imageFile!.path));
        }

        var response = await request.send();
        var res = await http.Response.fromStream(response);
        var jsonData = json.decode(res.body);

        if (jsonData['status'] == 'ok') {
          Fluttertoast.showToast(
            msg: jsonData['message'],
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        } else {
          Fluttertoast.showToast(
            msg: 'Update failed. Try again.',
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      } catch (e) {
        Fluttertoast.showToast(
          msg: 'Error: ${e.toString()}',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  bool _validateForm() {
    if (nameController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter your name',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return false;
    }
    if (emailController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter your email',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return false;
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emailController.text.trim())) {
      Fluttertoast.showToast(
        msg: 'Please enter a valid email',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return false;
    }
    if (phoneController.text.trim().isEmpty) {
      Fluttertoast.showToast(
        msg: 'Please enter your phone number',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    String finalImageUrl = _buildImageUrl();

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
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
                      const Text(
                        'EDIT PROFILE',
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
                              color: Colors.blue,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.blue.withOpacity(0.15),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.blue.withOpacity(0.5),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.2),
                              blurRadius: 15,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(75),
                          child: _imageFile != null
                              ? Image.file(
                                  _imageFile!,
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.cover,
                                )
                              : finalImageUrl.isNotEmpty
                                  ? Image.network(
                                      finalImageUrl,
                                      width: 150,
                                      height: 150,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null)
                                          return child;
                                        return Container(
                                          width: 150,
                                          height: 150,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.grey.shade900,
                                                Colors.grey.shade800,
                                              ],
                                            ),
                                          ),
                                          child: Center(
                                            child: CircularProgressIndicator(
                                              value: loadingProgress
                                                          .expectedTotalBytes !=
                                                      null
                                                  ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                  : null,
                                              strokeWidth: 2,
                                              color: Colors.blue,
                                            ),
                                          ),
                                        );
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              _buildDefaultAvatar(),
                                    )
                                  : _buildDefaultAvatar(),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                colors: [
                                  Colors.blue.shade600,
                                  Colors.purple.shade600,
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.3),
                                  blurRadius: 10,
                                  spreadRadius: 2,
                                ),
                              ],
                              border: Border.all(
                                color: Colors.white.withOpacity(0.2),
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                Column(
                  children: [
                    _buildTextField(
                      controller: nameController,
                      label: 'FULL NAME',
                      icon: Icons.person_rounded,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      controller: emailController,
                      label: 'EMAIL ADDRESS',
                      icon: Icons.email_rounded,
                      color: Colors.green,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      controller: placeController,
                      label: 'LOCATION',
                      icon: Icons.location_on_rounded,
                      color: Colors.orange,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      controller: phoneController,
                      label: 'PHONE NUMBER',
                      icon: Icons.phone_rounded,
                      color: Colors.purple,
                      keyboardType: TextInputType.phone,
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
                    onPressed: _isLoading ? null : _updateProfile,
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
                              const Icon(Icons.save_rounded, size: 22),
                              const SizedBox(width: 12),
                              Text(
                                'SAVE CHANGES',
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color color,
    TextInputType keyboardType = TextInputType.text,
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
      child: TextField(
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
        cursorColor: Colors.blue,
      ),
    );
  }

  Widget _buildDefaultAvatar() {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            Colors.grey.shade900,
            Colors.grey.shade800,
          ],
        ),
      ),
      child: const Icon(
        Icons.person_rounded,
        size: 60,
        color: Colors.white,
      ),
    );
  }
}
