import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import 'profile_page.dart';
import 'history_page.dart';
import 'calender_page.dart';
import 'government_schemes_page.dart';
import 'officers_page.dart';
import 'language_page.dart';
import 'faq_page.dart';
import 'helpline_page.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Features'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16),
        children: [
          _buildFeatureCard(
            context,
            Icons.person,
            'Profile',
            ProfilePage(),
          ),
          _buildFeatureCard(
            context,
            Icons.history,
            'Chat History',
            ChatHistoryPage(),
          ),
          _buildFeatureCard(
            context,
            Icons.calendar_today,
            'Crop Calendar',
            CalendarPage(),
          ),
          _buildFeatureCard(
            context,
            Icons.assignment,
            'Govt Schemes',
            GovernmentSchemesPage(),
          ),
          _buildFeatureCard(
            context,
            Icons.people,
            'Agri Officers',
            OfficersPage(),
          ),
          _buildFeatureCard(
  context,
  Icons.emergency,
  'Helpline & Support',
  HelplinePage(),
),
          _buildFeatureCard(
            context,
            Icons.language,
            'Language',
            LanguagePage(),
          ),
          _buildFeatureCard(
            context,
            Icons.help,
            'FAQ',
            FAQPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(BuildContext context, IconData icon, String title, Widget page) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: AppColors.primaryGreen),
            SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}