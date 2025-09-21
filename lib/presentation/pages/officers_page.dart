import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/models/officer_model.dart';

class OfficersPage extends StatelessWidget {
  final List<AgricultureOfficer> officers = [
    AgricultureOfficer(
      id: '1',
      name: 'Dr. Rajesh Kumar',
      position: 'Agricultural Officer',
      officeName: 'District Agriculture Office',
      location: 'Thiruvananthapuram',
      phoneNumber: '+91 9876543210',
      imageUrl: '',
      availability: ['Mon-Fri: 9AM-5PM', 'Sat: 9AM-1PM'],
    ),
    AgricultureOfficer(
      id: '2',
      name: 'Dr. Suresh Nair',
      position: 'Horticulture Officer',
      officeName: 'Regional Horticulture Office',
      location: 'Kochi',
      phoneNumber: '+91 9876543211',
      imageUrl: '',
      availability: ['Mon-Fri: 10AM-4PM'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Agriculture Officers'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: ListView.builder(
        itemCount: officers.length,
        itemBuilder: (context, index) {
          final officer = officers[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.primaryGreen,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: Text(officer.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(officer.position),
                  Text(officer.officeName),
                  Text('📍 ${officer.location}'),
                ],
              ),
              trailing: IconButton(
                icon: Icon(Icons.phone, color: AppColors.primaryGreen),
                onPressed: () => _callOfficer(officer.phoneNumber),
              ),
              onTap: () => _showOfficerDetails(context, officer),
            ),
          );
        },
      ),
    );
  }

  void _callOfficer(String phoneNumber) {
    // Implement phone call functionality
  }

  void _showOfficerDetails(BuildContext context, AgricultureOfficer officer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(officer.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Position: ${officer.position}'),
            Text('Office: ${officer.officeName}'),
            Text('Location: ${officer.location}'),
            Text('Phone: ${officer.phoneNumber}'),
            SizedBox(height: 16),
            Text('Availability:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...officer.availability.map((slot) => Text('• $slot')).toList(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () => _callOfficer(officer.phoneNumber),
            child: Text('Call'),
          ),
        ],
      ),
    );
  }
}