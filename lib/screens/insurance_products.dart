import 'package:flutter/material.dart';
import '../widgets/insurance_card.dart';

class InsuranceProductsScreen extends StatelessWidget {
  InsuranceProductsScreen({super.key});

  final List<Map<String, dynamic>> insuranceProducts = [
    {
      'title': 'التأمين الصحي',
      'description': 'تغطية طبية شاملة للعائلة والأفراد',
      'icon': Icons.health_and_safety,
      'color': Colors.green,
      'price': 'ريال يمني 500/شهرياً',
    },
    {
      'title': 'تأمين السيارات',
      'description': 'تغطية ضد الحوادث والسرقة',
      'icon': Icons.directions_car,
      'color': Colors.blue,
      'price': 'بدءاً من ريال يمني 1000',
    },
    {
      'title': 'تأمين المنازل',
      'description': 'حماية للمنزل ومحتوياته',
      'icon': Icons.home,
      'color': Colors.orange,
      'price': 'ريال يمني 300/شهرياً',
    },
    {
      'title': 'تأمين الحياة',
      'description': 'حماية مالية لعائلتك',
      'icon': Icons.family_restroom,
      'color': Colors.purple,
      'price': 'ريال يمني 200/شهرياً',
    },
    {
      'title': 'تأمين السفر',
      'description': 'تغطية خلال السفر داخل وخارج اليمن',
      'icon': Icons.flight,
      'color': Colors.teal,
      'price': 'بدءاً من ريال يمني 50',
    },
    {
      'title': 'تأمين الأعمال',
      'description': 'حماية للمشاريع التجارية',
      'icon': Icons.business,
      'color': Colors.brown,
      'price': 'أسعار مخصصة',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المنتجات التأمينية'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اختر نوع التأمين المناسب لك',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 2,
                mainAxisSpacing: 15,
                childAspectRatio: 0.85,
              ),
              itemCount: insuranceProducts.length,
              itemBuilder: (context, index) {
                final product = insuranceProducts[index];
                return InsuranceCard(
                  title: product['title'] as String,
                  description: product['description'] as String,
                  icon: product['icon'] as IconData,
                  color: product['color'] as Color,
                  price: product['price'] as String,
                  onTap: () {
                    _showProductDetails(context, product);
                  },
                );
              },
            ),
            SizedBox(height: 30),
            _buildFAQSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQSection() {
    final List<Map<String, String>> faqs = [
      {'question': 'كيف أقدم على تأمين؟', 'answer': 'يمكنك التقديم عبر التطبيق أو زيارة أقرب فرع'},
      {'question': 'ما هي مدة معالجة المطالبات؟', 'answer': 'تتم معالجة المطالبات خلال 7-14 يوم عمل'},
      {'question': 'هل يمكنني تجديد البوليصة؟', 'answer': 'نعم، يمكن التجديد قبل شهر من انتهاء الصلاحية'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: faqs.map((faq) {
        return ExpansionTile(
          title: Text(faq['question']!, style: TextStyle(fontWeight: FontWeight.w500)),
          children: [Padding(padding: EdgeInsets.all(16), child: Text(faq['answer']!))],
        );
      }).toList(),
    );
  }

  void _showProductDetails(BuildContext context, Map<String, dynamic> product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: product['color'].withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(product['icon'] as IconData, size: 35, color: product['color'] as Color),
                ),
              ),
              SizedBox(height: 20),
              Center(child: Text(product['title'] as String, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
              SizedBox(height: 15),
              Text(product['description'] as String, style: TextStyle(fontSize: 16, color: Colors.grey), textAlign: TextAlign.center),
              SizedBox(height: 20),
              Divider(),
              SizedBox(height: 20),
              Text('التغطية تشمل:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 10),
              _buildCoverageList(),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(product['price'] as String, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _showApplicationForm(context, product);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF0D47A1), padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                    child: Text('التقديم الآن'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCoverageList() {
    return Column(
      children: [
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('تغطية شاملة للمستشفيات')),
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('إسعاف مجاني')),
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('تحاليل وفحوصات')),
        ListTile(leading: Icon(Icons.check_circle, color: Colors.green), title: Text('استشارات طبية')),
      ],
    );
  }

  void _showApplicationForm(BuildContext context, Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('طلب ${product['title']}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: InputDecoration(labelText: 'الاسم الكامل', border: OutlineInputBorder())),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(labelText: 'رقم الهاتف', border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(labelText: 'البريد الإلكتروني', border: OutlineInputBorder()),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 15),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(labelText: 'نوع التغطية', border: OutlineInputBorder()),
                items: ['ذهبية', 'فضية', 'برونزية'].map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                onChanged: (value) {},
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم إرسال طلبك بنجاح'), backgroundColor: Colors.green));
            },
            child: Text('إرسال الطلب'),
          ),
        ],
      ),
    );
  }
}
