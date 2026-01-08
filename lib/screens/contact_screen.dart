import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactScreen extends StatefulWidget {
  ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedSubject = 'استفسار عام';

  final List<Map<String, dynamic>> _contactInfo = [
    {
      'title': 'المركز الرئيسي',
      'address': 'صنعاء - شارع التأمين - مقابل وزارة الصحة',
      'phone': '01-234567',
      'icon': Icons.business,
    },
    {
      'title': 'خدمة العملاء',
      'phone': '800-1234',
      'icon': Icons.headset_mic,
    },
    {
      'title': 'المطالبات',
      'phone': '01-765432',
      'icon': Icons.description,
    },
    {
      'title': 'الطوارئ',
      'phone': '199',
      'description': 'خدمة الطوارئ على مدار 24 ساعة',
      'icon': Icons.emergency,
    },
  ];

  final List<String> _subjects = [
    'استفسار عام',
    'تقديم مطالبة',
    'استفسار عن بوليصة',
    'اقتراح أو شكوى',
    'طلب تأمين جديد',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الاتصال بنا'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactInfo(),
            SizedBox(height: 30),
            _buildContactForm(),
            SizedBox(height: 30),
            _buildBranchesSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'معلومات الاتصال',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        SizedBox(height: 15),

        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 5,
            mainAxisSpacing: 15,
            childAspectRatio: 1.2,
          ),
          itemCount: _contactInfo.length,
          itemBuilder: (context, index) {
            final info = _contactInfo[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          info['icon'] as IconData,
                          color: Color(0xFF0D47A1),
                        ),
                        SizedBox(width: 10),
                        Text(
                          info['title'] as String,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    if (info['address'] != null)
                      Padding(
                        padding: EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            Icon(Icons.location_on, size: 14, color: Colors.grey),
                            SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                info['address'] as String,
                                style: TextStyle(fontSize: 12),
                                maxLines: 2,
                              ),
                            ),
                          ],
                        ),
                      ),

                    if (info['phone'] != null)
                      GestureDetector(
                        onTap: () => _makeCall(info['phone'] as String),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Row(
                            children: [
                              Icon(Icons.phone, size: 14, color: Colors.grey),
                              SizedBox(width: 5),
                              Text(
                                info['phone'] as String,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (info['email'] != null)
                      GestureDetector(
                        onTap: () => _sendEmail(info['email'] as String),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 5),
                          child: Row(
                            children: [
                              Icon(Icons.email, size: 14, color: Colors.grey),
                              SizedBox(width: 5),
                              Text(
                                info['email'] as String,
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (info['description'] != null)
                      Text(
                        info['description'] as String,
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'أرسل رسالة',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        SizedBox(height: 15),

        Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _selectedSubject,
                decoration: InputDecoration(
                  labelText: 'الموضوع',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _subjects.map((subject) {
                  return DropdownMenuItem(
                    value: subject,
                    child: Text(subject),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedSubject = value!;
                  });
                },
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال الاسم';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: 'البريد الإلكتروني',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'الرجاء إدخال البريد الإلكتروني';
                        }
                        if (!value.contains('@')) {
                          return 'البريد الإلكتروني غير صالح';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: 'رقم الهاتف',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _messageController,
                decoration: InputDecoration(
                  labelText: 'الرسالة',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال الرسالة';
                  }
                  if (value.length < 10) {
                    return 'الرسالة قصيرة جداً';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0D47A1),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text('إرسال الرسالة'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBranchesSection() {
    final List<Map<String, String>> branches = [
      {'city': 'صنعاء', 'phone': '01-111111', 'address': 'شارع التأمين'},
      {'city': 'عدن', 'phone': '02-222222', 'address': 'خور مكسر'},
      {'city': 'تعز', 'phone': '04-333333', 'address': '26 سبتمبر'},
      {'city': 'حضرموت', 'phone': '05-444444', 'address': 'المكلا'},
      {'city': 'مأرب', 'phone': '06-555555', 'address': 'وسط المدينة'},
      {'city': 'إب', 'phone': '03-666666', 'address': 'المركز'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'فروعنا',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        SizedBox(height: 15),

        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: branches.length,
            itemBuilder: (context, index) {
              final branch = branches[index];
              return Container(
                width: 180,
                margin: EdgeInsets.only(right: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 5,
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        branch['city']!,
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 10),

                      Row(
                        children: [
                          Icon(Icons.location_on, size: 14, color: Colors.grey),
                          SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              branch['address']!,
                              style: TextStyle(fontSize: 12),
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),

                      GestureDetector(
                        onTap: () => _makeCall(branch['phone']!),
                        child: Row(
                          children: [
                            Icon(Icons.phone, size: 14, color: Colors.grey),
                            SizedBox(width: 5),
                            Text(
                              branch['phone']!,
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),

                      Spacer(),

                      ElevatedButton(
                        onPressed: () => _getDirections(branch['city']!),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF0D47A1),
                          minimumSize: Size(double.infinity, 35),
                        ),
                        child: Text('الاتجاهات'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('تم الإرسال'),
          content: Text('شكراً لتواصلك معنا. سنرد عليك في أقرب وقت.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _clearForm();
              },
              child: Text('موافق'),
            ),
          ],
        ),
      );
    }
  }

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _messageController.clear();
    setState(() {
      _selectedSubject = 'استفسار عام';
    });
  }

  Future<void> _makeCall(String phoneNumber) async {
    final url = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تعذر فتح تطبيق الهاتف'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _sendEmail(String email) async {
    final url = Uri.parse('mailto:$email');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تعذر فتح تطبيق البريد'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _getDirections(String location) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('جاري البحث عن فرع $location'),
        backgroundColor: Colors.green,
      ),
    );
  }
}
