import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/models/government_scheme_model.dart';

class GovernmentSchemesPage extends StatelessWidget {
  final List<GovernmentScheme> schemes = [
    GovernmentScheme(
      id: '1',
      title: 'PM-KISAN Scheme',
      description: 'Financial assistance to farmers',
      eligibility: 'All farmer families irrespective of the size of land holdings',
      benefits: '₹6,000 per year in three equal installments',
      applicationProcess: 'Apply through Common Service Centers or online portal',
      imageUrl: '',
    ),
    GovernmentScheme(
      id: '2',
      title: 'Soil Health Card Scheme',
      description: 'Provides soil health cards to farmers',
      eligibility: 'All farmers across the country',
      benefits: 'Better fertilizer management and increased productivity',
      applicationProcess: 'Contact local agriculture office or apply online',
      imageUrl: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Government Schemes'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: ListView.builder(
        itemCount: schemes.length,
        itemBuilder: (context, index) {
          final scheme = schemes[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ExpansionTile(
              leading: Icon(Icons.agriculture, color: AppColors.primaryGreen),
              title: Text(scheme.title),
              subtitle: Text(scheme.description),
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSchemeDetail('Eligibility', scheme.eligibility),
                      _buildSchemeDetail('Benefits', scheme.benefits),
                      _buildSchemeDetail('Application Process', scheme.applicationProcess),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Apply Now'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSchemeDetail(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(content),
        SizedBox(height: 12),
      ],
    );
  }
}