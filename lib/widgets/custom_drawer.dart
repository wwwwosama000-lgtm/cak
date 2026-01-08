import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/contact_screen.dart';
import '../screens/policies_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 40,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'أحمد محمد',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'ahmed@yemeninsurance.com',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(
              context,
              Icons.home,
              'الرئيسية',
                  () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  HomeScreen()),
                );
              },
            ),
            _buildDrawerItem(
              context,
              Icons.person,
              'حسابي',
                  () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
            ),
            _buildDrawerItem(
              context,
              Icons.assignment,
              'بوالص التأمين',
                  () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  PoliciesScreen()),
                );
              },
            ),
            _buildDrawerItem(
              context,
              Icons.history,
              'سجل المطالبات',
                  () {
                Navigator.pop(context);
                // Add claims history screen
              },
            ),
            _buildDrawerItem(
              context,
              Icons.payment,
              'الدفع والتجديد',
                  () {
                Navigator.pop(context);
                // Add payment screen
              },
            ),
            _buildDrawerItem(
              context,
              Icons.local_hospital,
              'المستشفيات',
                  () {
                Navigator.pop(context);
                // Add hospitals screen
              },
            ),
             Divider(),
            _buildDrawerItem(
              context,
              Icons.settings,
              'الإعدادات',
                  () {
                Navigator.pop(context);
                // Add settings screen
              },
            ),
            _buildDrawerItem(
              context,
              Icons.help,
              'المساعدة',
                  () {
                Navigator.pop(context);
                // Add help screen
              },
            ),
            _buildDrawerItem(
              context,
              Icons.phone,
              'الاتصال بنا',
                  () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>  ContactScreen()),
                );
              },
            ),
            _buildDrawerItem(
              context,
              Icons.logout,
              'تسجيل الخروج',
                  () {
                Navigator.pop(context);
                _showLogoutDialog(context);
              },
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
      BuildContext context,
      IconData icon,
      String title,
      VoidCallback onTap, {
        Color color = const Color(0xFF0D47A1),
      }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(color: color)),
      onTap: onTap,
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title:  Text('تسجيل الخروج'),
        content:  Text('هل أنت متأكد من رغبتك في تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Add logout logic here
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child:  Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}