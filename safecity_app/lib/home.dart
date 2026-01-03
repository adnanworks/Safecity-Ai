//
// import 'package:flutter/material.dart';
// import 'package:safecity_app/send_somplaint.dart';
// import 'package:safecity_app/view_bus.dart';
// import 'package:safecity_app/view_place.dart';
// import 'package:safecity_app/view_profile.dart';
//
// import '../login_page.dart';
//
//
// void main() {
//   runApp(const Home());
// }
//
// class Home extends StatelessWidget {
//   const Home({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Home Page Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//         useMaterial3: true,
//       ),
//       home: const HomePage(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }
//
//   class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => oldstd_homePageState();
// }
//
// class oldstd_homePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Welcome Home'),
//         centerTitle: true,
//         backgroundColor: Theme.of(context).colorScheme.primary,
//         foregroundColor: Colors.white,
//         elevation: 4,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//
//             const SizedBox(height: 30),
//             const Text(
//               'Hello,  Welcome Back!',
//               style: TextStyle(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 10),
//
//             const SizedBox(height: 40),
//
//
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => viewProfilePage(title: '')),
//                 );
//               },
//               child: const Text('View Profile'),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size.fromHeight(50),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ViewrBusPage(title: '')),
//                 );
//               },
//               child: const Text('View Bus'),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size.fromHeight(50),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => SendComplaintPage(title: ''))
//                 );
//               },
//               child: const Text('Send Complaint'),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size.fromHeight(50),
//               ),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => ViewPlacepage(title: '')),
//                 );
//               },
//               child: const Text('View Place'),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size.fromHeight(50),
//               ),
//             ),
//             // const SizedBox(height: 20),
//             // // ElevatedButton(
//             // //   onPressed: () {
//             // //     Navigator.push(
//             // //       context,
//             // //       MaterialPageRoute(builder: (context) => cstd_sendComplaintPage(title: '')),
//             // //     );
//             // //   },
//             // //   child: const Text('Send Complaint'),
//             // //   style: ElevatedButton.styleFrom(
//             // //     minimumSize: const Size.fromHeight(50),
//             // //   ),
//             // // ),
//             // const SizedBox(height: 20),
//             //
//             // const SizedBox(height: 30),
//             // Center(
//             //   child: TextButton(
//             //     onPressed: () {
//             //       Navigator.push(
//             //         context,
//             //         MaterialPageRoute(builder: (context) => oldstd_changepwdPage(title: '')),
//             //       );
//             //     },
//             //     child: const Text(
//             //       'Change Password',
//             //       style: TextStyle(color: Colors.red),
//             //     ),
//             //   ),
//             // ),
//             const SizedBox(height: 10),
//             Center(
//               child: TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => MyLoginPage(title: '')),
//                   );
//                 },
//                 child: const Text(
//                   'Log Out',
//                   style: TextStyle(color: Colors.red),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//

import 'package:flutter/material.dart';
import 'package:safecity_app/send_somplaint.dart';
import 'package:safecity_app/view_bus.dart';
import 'package:safecity_app/view_place.dart';
import 'package:safecity_app/view_profile.dart';
import '../login_page.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'change_pwd.dart';

void main() {
  runApp(const Home());
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeCity',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A0A2A),
          brightness: Brightness.dark,
          primary: const Color(0xFF00D4FF),
          secondary: const Color(0xFF00FF88),
          background: const Color(0xFF0A0A2A),
          surface: const Color(0xFF121240),
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'Orbitron',
            fontWeight: FontWeight.w800,
            fontSize: 32,
            color: Colors.white,
          ),
          displayMedium: TextStyle(
            fontFamily: 'Orbitron',
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: Colors.white,
          ),
          bodyLarge: TextStyle(
            fontFamily: 'Rajdhani',
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.white70,
          ),
        ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentCarouselIndex = 0;
  int _selectedIndex = 0;

  final List<String> _carouselImages = [
    'assets/s1.jpg',
    'assets/s2.jpg',
    'assets/s3.jpg',
  ];

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomeContent(_carouselImages, _currentCarouselIndex, (index) {
        setState(() {
          _currentCarouselIndex = index;
        });
      }),
      ViewrBusPage(title: ''),
      ViewPlacepage(title: ''),
      SendComplaintPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(context),
      appBar: AppBar(
        title: ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(
              colors: [
                Color(0xFF00D4FF),
                Color(0xFF00FF88),
                Color(0xFF00D4FF),
              ],
              stops: [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          child: const Text(
            'SAFECITY',
            style: TextStyle(
              fontFamily: 'Orbitron',
              fontWeight: FontWeight.w800,
              fontSize: 24,
              color: Colors.white,
            ),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF0A0A2A).withOpacity(0.95),
                const Color(0xFF0A0A2A).withOpacity(0.8),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00D4FF).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.menu, size: 24, color: Colors.white),
          ),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0A0A2A),
            Color(0xFF121240),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF00D4FF).withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4FF).withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _selectedIndex == 0
                    ? const LinearGradient(
                  colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
              ),
              child: Icon(
                Icons.home,
                color: _selectedIndex == 0 ? Colors.white : Colors.white.withOpacity(0.7),
              ),
            ),
            label: 'HOME',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _selectedIndex == 1
                    ? const LinearGradient(
                  colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
              ),
              child: Icon(
                Icons.directions_bus,
                color: _selectedIndex == 1 ? Colors.white : Colors.white.withOpacity(0.7),
              ),
            ),
            label: 'BUS',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _selectedIndex == 2
                    ? const LinearGradient(
                  colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
              ),
              child: Icon(
                Icons.location_on,
                color: _selectedIndex == 2 ? Colors.white : Colors.white.withOpacity(0.7),
              ),
            ),
            label: 'PLACES',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _selectedIndex == 3
                    ? const LinearGradient(
                  colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                    : null,
              ),
              child: Icon(
                Icons.report,
                color: _selectedIndex == 3 ? Colors.white : Colors.white.withOpacity(0.7),
              ),
            ),
            label: 'REPORT',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white.withOpacity(0.7),
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0A2A),
              Color(0xFF121240),
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                top: 60,
                left: 24,
                right: 24,
                bottom: 30,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'USER',
                    style: TextStyle(
                      fontFamily: 'Orbitron',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),

                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 20),
                children: [
                  _buildCyberDrawerItem(
                    icon: Icons.person_outline,
                    title: 'Profile',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => viewProfilePage(title: '')),
                      );
                    },
                  ),
                  _buildCyberDrawerItem(
                    icon: Icons.person_outline,
                    title: 'Change Pwd',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => std_changepwdPage(title: '')),
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(24),
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF5252), Color(0xFFFF6B6B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyLoginPage(title: '')),
                    );
                  },
                  icon: const Icon(Icons.logout, size: 22),
                  label: const Text(
                    'LOGOUT',
                    style: TextStyle(
                      fontFamily: 'Rajdhani',
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                    minimumSize: const Size(double.infinity, 56),
                    shadowColor: Colors.transparent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCyberDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF121240).withOpacity(0.8),
            const Color(0xFF0A0A2A).withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF00D4FF).withOpacity(0.3),
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00D4FF), Color(0xFF00FF88)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Rajdhani',
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: const Color(0xFF00D4FF),
        ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

// --- HomeContent with only one image and info below ---
class HomeContent extends StatelessWidget {
  final List<String> carouselImages;
  final int currentIndex;
  final Function(int) onPageChanged;

  const HomeContent(this.carouselImages, this.currentIndex, this.onPageChanged, {super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            height: 220,
            child: CarouselSlider.builder(
              itemCount: carouselImages.length,
              itemBuilder: (context, index, realIndex) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        carouselImages[index],
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                          ),
                        ),
                        padding: const EdgeInsets.all(16),
                        alignment: Alignment.bottomLeft,

                      ),
                    ],
                  ),
                );
              },
              options: CarouselOptions(
                height: 220,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.8,
                onPageChanged: (index, reason) => onPageChanged(index),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Single image with info
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/g.jpg',
              fit: BoxFit.cover,
              width: double.infinity,
              height: 300,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'In this app, you can easily report any unsafe situation, and '
                'smart AI will analyze your complaint, predict the risk level, and identify the type of crime.',
            style: TextStyle(
              fontFamily: 'Rajdhani',
              color: Colors.white70,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}





