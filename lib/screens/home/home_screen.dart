import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/theme.dart';
import '../dashboard/student_dashboard.dart';
import '../dashboard/teacher_dashboard.dart';
import '../dashboard/admin_dashboard.dart';
import '../auth/login_screen.dart';
import '../attendance/qr_scanner_screen.dart';
import '../attendance/qr_generator_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _userRole = 'student';
  String _userName = 'User';
  String? _profileImageUrl;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      setState(() {
        _userName = user.userMetadata?['name'] ?? 'User';
        _userRole = user.userMetadata?['role'] ?? 'student';
        _profileImageUrl = user.userMetadata?['profile_image_url'];
      });
    }
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await Supabase.instance.client.auth.signOut();
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      }
    }
  }

  void _navigateToQR() {
    if (_userRole == 'teacher' || _userRole == 'admin') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const QRGeneratorScreen(qrData: '', title: '',subtitle: '',)),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const QrScannerScreen()),
      );
    }
  }

  List<Widget> get _screens {
    switch (_userRole) {
      case 'teacher':
        return [
          const TeacherDashboard(),
          const Center(child: Text('Classes')),
          const Center(child: Text('Analytics')),
        ];
      case 'admin':
        return [
          const AdminDashboard(),
          const Center(child: Text('Users')),
          const Center(child: Text('Reports')),
        ];
      default:
        return [
          const StudentDashboard(),
          const Center(child: Text('Attendance History')),
          const Center(child: Text('My Grades')),
        ];
    }
  }

  List<BottomNavigationBarItem> get _navItems {
    switch (_userRole) {
      case 'teacher':
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.class_), label: 'Classes'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
        ];
      case 'admin':
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Users'),
          BottomNavigationBarItem(icon: Icon(Icons.assessment), label: 'Reports'),
        ];
      default:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.grade), label: 'Grades'),
        ];
    }
  }

  Color get _themeColor {
    switch (_userRole) {
      case 'teacher':
        return AppTheme.mysticPink;
      case 'admin':
        return AppTheme.skyBlue;
      default:
        return AppTheme.enchantedPurple;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EduTrack'),
        backgroundColor: _themeColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PopupMenuButton<String>(
              offset: const Offset(0, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              icon: _profileImageUrl != null
                  ? CircleAvatar(
                radius: 18,
                backgroundImage: CachedNetworkImageProvider(_profileImageUrl!),
              )
                  : CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: _themeColor, size: 20),
              ),
              onSelected: (value) {
                if (value == 'logout') {
                  _signOut();
                } else if (value == 'profile') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile screen coming soon!')),
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  enabled: false,
                  child: Column(
                    children: [
                      _profileImageUrl != null
                          ? CircleAvatar(
                        radius: 35,
                        backgroundImage: CachedNetworkImageProvider(_profileImageUrl!),
                      )
                          : CircleAvatar(
                        radius: 35,
                        backgroundColor: _themeColor,
                        child: Icon(Icons.person, color: Colors.white, size: 40),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: _themeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          _userRole.toUpperCase(),
                          style: TextStyle(
                            color: _themeColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem<String>(
                  value: 'profile',
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text('My Profile'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuItem<String>(
                  value: 'settings',
                  child: ListTile(
                    leading: Icon(Icons.settings),
                    title: Text('Settings'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem<String>(
                  value: 'logout',
                  child: ListTile(
                    leading: Icon(Icons.logout, color: Colors.red),
                    title: Text('Sign Out', style: TextStyle(color: Colors.red)),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: _themeColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: _navItems,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToQR,
        backgroundColor: _themeColor,
        foregroundColor: Colors.white,
        elevation: 8,
        icon: Icon(
          _userRole == 'student' ? Icons.qr_code_scanner : Icons.qr_code_2,
        ),
        label: Text(
          _userRole == 'student' ? 'Scan QR' : 'Generate QR',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}