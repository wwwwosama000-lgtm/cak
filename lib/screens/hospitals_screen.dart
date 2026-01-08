import 'package:flutter/material.dart';

class HospitalsScreen extends StatefulWidget {
  HospitalsScreen({super.key});

  @override
  State<HospitalsScreen> createState() => _HospitalsScreenState();
}

class _HospitalsScreenState extends State<HospitalsScreen> {
  String _selectedCity = 'الكل';
  final List<String> _cities = ['الكل', 'صنعاء', 'عدن', 'تعز', 'حضرموت', 'مأرب'];

  final List<Map<String, dynamic>> _hospitals = [
    {
      'name': 'مستشفى الثورة العام',
      'city': 'صنعاء',
      'address': 'شارع الزبيري - صنعاء',
      'phone': '01-123456',
      'specialties': ['العام', 'الطوارئ', 'العمليات'],
      'rating': 4.5,
      'distance': '2.5 كم',
      'image': 'assets/images/hospital1.jpg',
    },
    {
      'name': 'مستشفى الكويت التخصصي',
      'city': 'عدن',
      'address': 'خور مكسر - عدن',
      'phone': '02-654321',
      'specialties': ['تخصصي', 'قلب', 'أطفال'],
      'rating': 4.2,
      'distance': '5.1 كم',
      'image': 'assets/images/hospital2.jpg',
    },
    {
      'name': 'مستشفى السبعين',
      'city': 'صنعاء',
      'address': 'حي السبعين - صنعاء',
      'phone': '01-987654',
      'specialties': ['طوارئ', 'نساء', 'جراحة'],
      'rating': 4.0,
      'distance': '3.8 كم',
      'image': 'assets/images/hospital3.jpg',
    },
    {
      'name': 'مستشفى ابن خلدون',
      'city': 'تعز',
      'address': 'شارع 26 سبتمبر - تعز',
      'phone': '04-112233',
      'specialties': ['عام', 'أسنان', 'عيون'],
      'rating': 4.3,
      'distance': '1.2 كم',
      'image': 'assets/images/hospital4.jpg',
    },
    {
      'name': 'مستشفى الصداقة',
      'city': 'حضرموت',
      'address': 'المكلا - حضرموت',
      'phone': '05-445566',
      'specialties': ['عام', 'باطنة', 'جلدية'],
      'rating': 4.1,
      'distance': '4.5 كم',
      'image': 'assets/images/hospital5.jpg',
    },
    {
      'name': 'مستشفى مأرب العام',
      'city': 'مأرب',
      'address': 'وسط المدينة - مأرب',
      'phone': '06-778899',
      'specialties': ['طوارئ', 'عظام', 'مسالك'],
      'rating': 3.9,
      'distance': '0.8 كم',
      'image': 'assets/images/hospital6.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المستشفيات المعتمدة'),
        actions: [
          IconButton(
            icon: Icon(Icons.map),
            onPressed: () => _openMap(context),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCityFilter(),
          SizedBox(height: 10),
          _buildSearchBar(),
          SizedBox(height: 15),
          Expanded(
            child: _buildHospitalsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCityFilter() {
    return Container(
      height: 60,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _cities.length,
        itemBuilder: (context, index) {
          final city = _cities[index];
          final isSelected = _selectedCity == city;

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Text(city),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCity = selected ? city : 'الكل';
                });
              },
              backgroundColor: Colors.grey[200],
              selectedColor: Color(0xFF0D47A1),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'ابحث عن مستشفى...',
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[200],
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildHospitalsList() {
    List<Map<String, dynamic>> filteredHospitals = _hospitals;

    if (_selectedCity != 'الكل') {
      filteredHospitals =
          _hospitals.where((h) => h['city'] == _selectedCity).toList();
    }

    if (filteredHospitals.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_hospital, size: 80, color: Colors.grey[400]),
            SizedBox(height: 20),
            Text(
              'لا توجد مستشفيات في $_selectedCity',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: filteredHospitals.length,
      itemBuilder: (context, index) {
        return _buildHospitalCard(context, filteredHospitals[index]);
      },
    );
  }

  Widget _buildHospitalCard(BuildContext context, Map<String, dynamic> hospital) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => _showHospitalDetails(context, hospital),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              Icon(Icons.local_hospital, size: 40, color: Color(0xFF0D47A1)),
              SizedBox(width: 15),
              Expanded(
                child: Text(
                  hospital['name'],
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                icon: Icon(Icons.call, color: Color(0xFF0D47A1)),
                onPressed: () =>
                    _callHospital(context, hospital['phone']),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHospitalDetails(BuildContext context, Map<String, dynamic> hospital) {}
  void _callHospital(BuildContext context, String phone) {}
  void _getDirections(BuildContext context, String hospitalName) {}
  void _openMap(BuildContext context) {}
}
