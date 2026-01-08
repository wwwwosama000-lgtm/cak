import 'package:flutter/material.dart';

class PoliciesScreen extends StatelessWidget {
  PoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('بوالص التأمين')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSummaryCard(),
          SizedBox(height: 20),
          ..._buildPoliciesList(context),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ملخص بوالصك',
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryItem('3', 'بوالص نشطة'),
              _buildSummaryItem('ريال يمني 1,500', 'القسط الشهري'),
              _buildSummaryItem('15 مارس', 'آخر تجديد'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  List<Widget> _buildPoliciesList(BuildContext context) {
    final policies = [
      {'type': 'تأمين صحي عائلي', 'number': 'POL-2024-001', 'expiry': '2024-12-31', 'premium': '500 ريال/شهري', 'status': 'نشط'},
      {'type': 'تأمين سيارة', 'number': 'POL-2024-002', 'expiry': '2024-09-30', 'premium': '300 ريال/شهري', 'status': 'نشط'},
      {'type': 'تأمين منزل', 'number': 'POL-2023-003', 'expiry': '2024-06-30', 'premium': '200 ريال/شهري', 'status': 'قيد التجديد'},
    ];

    return policies.map((policy) {
      return Card(
        margin: EdgeInsets.only(bottom: 15),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFF0D47A1).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.assignment, color: Color(0xFF0D47A1)),
          ),
          title: Text(policy['type']!),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('رقم البوليصة: ${policy['number']}'),
              Text('تنتهي في: ${policy['expiry']}'),
            ],
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(policy['premium']!, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
              SizedBox(height: 5),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: policy['status'] == 'نشط' ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(policy['status']!, style: TextStyle(color: policy['status'] == 'نشط' ? Colors.green : Colors.orange, fontSize: 12)),
              ),
            ],
          ),
          onTap: () => _viewPolicyDetails(context, policy),
        ),
      );
    }).toList();
  }

  void _viewPolicyDetails(BuildContext context, Map<String, String> policy) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(policy['type']!),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('رقم البوليصة: ${policy['number']}'),
              Text('تاريخ الانتهاء: ${policy['expiry']}'),
              Text('القسط: ${policy['premium']}'),
              Text('الحالة: ${policy['status']}'),
              SizedBox(height: 15),
              Text('التغطية تشمل:'),
              Text('• مصاريف المستشفى'),
              Text('• العمليات الجراحية'),
              Text('• الأدوية'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('إغلاق')),
          if (policy['status'] == 'قيد التجديد')
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم طلب تجديد البوليصة'), backgroundColor: Colors.green));
              },
              child: Text('تجديد الآن'),
            ),
        ],
      ),
    );
  }
}
