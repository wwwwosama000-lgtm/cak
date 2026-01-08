import 'package:flutter/material.dart';

class ClaimsScreen extends StatelessWidget {
  ClaimsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('المطالبات')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // زر تقديم مطالبة جديدة
          ElevatedButton.icon(
            onPressed: () => _submitNewClaim(context),
            icon: Icon(Icons.add),
            label: Text('تقديم مطالبة جديدة'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF0D47A1),
              padding: EdgeInsets.all(16),
            ),
          ),
          SizedBox(height: 20),
          // قائمة المطالبات
          ..._buildClaimsList(context),
        ],
      ),
    );
  }

  List<Widget> _buildClaimsList(BuildContext context) {
    final claims = [
      {'status': 'مقبول', 'type': 'تأمين صحي', 'date': '2024-03-15', 'amount': '500,000 ريال'},
      {'status': 'قيد المراجعة', 'type': 'تأمين سيارة', 'date': '2024-03-10', 'amount': '200,000 ريال'},
      {'status': 'مكتمل', 'type': 'تأمين منزل', 'date': '2024-03-05', 'amount': '1,000,000 ريال'},
    ];

    return claims.map((claim) {
      Color statusColor = Colors.grey;
      if (claim['status'] == 'مقبول') statusColor = Colors.green;
      if (claim['status'] == 'قيد المراجعة') statusColor = Colors.orange;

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
            child: Icon(Icons.description, color: Color(0xFF0D47A1)),
          ),
          title: Text(claim['type']!),
          subtitle: Text('التاريخ: ${claim['date']}'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  claim['status']!,
                  style: TextStyle(color: statusColor, fontSize: 12),
                ),
              ),
              SizedBox(height: 4),
              Text(
                claim['amount']!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          onTap: () => _viewClaimDetails(context, claim),
        ),
      );
    }).toList();
  }

  void _submitNewClaim(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'تقديم مطالبة جديدة',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'نوع التأمين',
                  border: OutlineInputBorder(),
                ),
                items: ['تأمين صحي', 'تأمين سيارة', 'تأمين منزل']
                    .map((type) => DropdownMenuItem(
                  value: type,
                  child: Text(type),
                ))
                    .toList(),
                onChanged: (value) {},
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  labelText: 'وصف المطالبة',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 15),
              TextField(
                decoration: InputDecoration(
                  labelText: 'المبلغ المطلوب',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('تم تقديم المطالبة بنجاح'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0D47A1),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text('تقديم المطالبة'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _viewClaimDetails(BuildContext context, Map<String, String> claim) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('تفاصيل المطالبة - ${claim['type']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('النوع: ${claim['type']}'),
            Text('التاريخ: ${claim['date']}'),
            Text('الحالة: ${claim['status']}'),
            Text('المبلغ: ${claim['amount']}'),
            SizedBox(height: 10),
            Text('تفاصيل إضافية:'),
            Text('• تمت الموافقة على المطالبة'),
            Text('• سيتم التحويل خلال 3 أيام عمل'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إغلاق'),
          ),
        ],
      ),
    );
  }
}
