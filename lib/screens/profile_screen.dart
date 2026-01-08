import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  // بيانات المستخدم
  Map<String, String> userData = {
    'name': 'أحمد فؤاد',
    'email': 'ahmed@yemeninsurance.com',
    'phone': '+967 777 123 456',
    'address': 'صنعاء - شارع التأمين',
    'memberSince': 'يناير 2022',
  };

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حسابي')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // صورة الملف الشخصي
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xFF0D47A1).withOpacity(0.1),
                backgroundImage: _profileImage != null
                    ? FileImage(_profileImage!) as ImageProvider
                    : const AssetImage('assets/images/profile.png'),
                child: _profileImage == null
                    ? const Icon(
                  Icons.camera_alt,
                  size: 30,
                  color: Color(0xFF0D47A1),
                )
                    : null,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'تغيير الصورة',
              style: TextStyle(color: Color(0xFF0D47A1)),
            ),
            const SizedBox(height: 30),

            // معلومات المستخدم
            ...userData.entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      entry.key == 'name'
                          ? 'الاسم'
                          : entry.key == 'email'
                          ? 'البريد الإلكتروني'
                          : entry.key == 'phone'
                          ? 'الهاتف'
                          : entry.key == 'address'
                          ? 'العنوان'
                          : 'عضو منذ',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    Text(
                      entry.value,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 30),

            // الإعدادات
            const Text(
              'الإعدادات',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D47A1),
              ),
            ),
            const SizedBox(height: 15),
            ..._buildSettingsItems(),

            const SizedBox(height: 40),

            // زر تسجيل الخروج
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('تسجيل الخروج'),
                    content: const Text('هل أنت متأكد من رغبتك في تسجيل الخروج؟'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('إلغاء'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          // Add logout logic
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        child: const Text('تسجيل الخروج'),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('تسجيل الخروج'),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSettingsItems() {
    return [
      _buildSettingsItem(Icons.notifications, 'الإشعارات', true),
      _buildSettingsItem(Icons.language, 'اللغة', false),
      _buildSettingsItem(Icons.security, 'الأمان', false),
      _buildSettingsItem(Icons.help, 'المساعدة والدعم', false),
    ];
  }

  Widget _buildSettingsItem(IconData icon, String title, bool hasSwitch) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF0D47A1)),
      title: Text(title),
      trailing: hasSwitch
          ? Switch(
        value: true,
        onChanged: (value) {},
        activeColor: const Color(0xFF0D47A1),
      )
          : const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}