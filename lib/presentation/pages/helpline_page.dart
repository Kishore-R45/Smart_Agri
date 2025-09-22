import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/colors.dart';
import '../../data/models/helpline_model.dart';
import '../../services/helpline_service.dart';

class HelplinePage extends StatefulWidget {
  const HelplinePage({Key? key}) : super(key: key);

  @override
  _HelplinePageState createState() => _HelplinePageState();
}

class _HelplinePageState extends State<HelplinePage> {
  final TextEditingController _searchController = TextEditingController();
  List<HelplineCategory> _categories = [];
  List<Helpline> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _categories = HelplineService.getHelplineCategories();
  }

  void _searchHelplines(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
      if (_isSearching) {
        _searchResults = HelplineService.searchHelplines(query);
      }
    });
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot make call to $phoneNumber')),
      );
    }
  }

  Future<void> _sendEmail(String email) async {
    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot send email to $email')),
      );
    }
  }

  Future<void> _openWebsite(String url) async {
    if (url.isEmpty) return;
    
    final Uri websiteUri = Uri.parse(url);
    if (await canLaunchUrl(websiteUri)) {
      await launchUrl(websiteUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Cannot open website: $url')),
      );
    }
  }

  Widget _buildCategoryCard(HelplineCategory category) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ExpansionTile(
        leading: Text(category.icon, style: TextStyle(fontSize: 24)),
        title: Text(
          category.title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryGreen,
          ),
        ),
        children: category.helplines.map((helpline) => _buildHelplineTile(helpline)).toList(),
      ),
    );
  }

  Widget _buildHelplineTile(Helpline helpline) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: helpline.isEmergency ? Colors.red.shade100 : AppColors.lightGreen.withOpacity(0.2),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Icon(
          helpline.isEmergency ? Icons.warning : Icons.help_outline,
          color: helpline.isEmergency ? Colors.red : AppColors.primaryGreen,
        ),
      ),
      title: Text(
        helpline.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: helpline.isEmergency ? Colors.red : AppColors.textDark,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(helpline.description),
          SizedBox(height: 4),
          Wrap(
            spacing: 4,
            children: helpline.services.take(3).map((service) => Chip(
              label: Text(service),
              backgroundColor: AppColors.lightGreen.withOpacity(0.2),
              labelStyle: TextStyle(fontSize: 12),
            )).toList(),
          ),
        ],
      ),
      onTap: () => _showHelplineDetails(helpline),
    );
  }

  void _showHelplineDetails(Helpline helpline) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildHelplineDetails(helpline),
    );
  }

  Widget _buildHelplineDetails(Helpline helpline) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 60,
              height: 4,
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            helpline.name,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryGreen,
            ),
          ),
          SizedBox(height: 8),
          Text(
            helpline.description,
            style: TextStyle(color: AppColors.textLight),
          ),
          SizedBox(height: 16),
          _buildContactInfo(Icons.phone, helpline.phone, () => _makePhoneCall(helpline.phone)),
          if (helpline.email.isNotEmpty)
            _buildContactInfo(Icons.email, helpline.email, () => _sendEmail(helpline.email)),
          if (helpline.website.isNotEmpty)
            _buildContactInfo(Icons.language, helpline.website, () => _openWebsite(helpline.website)),
          if (helpline.address.isNotEmpty)
            _buildContactInfo(Icons.location_on, helpline.address, null),
          SizedBox(height: 16),
          Text(
            'Services Offered:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: helpline.services.map((service) => Chip(
              label: Text(service),
              backgroundColor: AppColors.lightGreen.withOpacity(0.2),
            )).toList(),
          ),
          SizedBox(height: 20),
          if (helpline.phone.isNotEmpty)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _makePhoneCall(helpline.phone),
                icon: Icon(Icons.phone),
                label: Text('Call Now'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: helpline.isEmergency ? Colors.red : AppColors.primaryGreen,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(IconData icon, String text, VoidCallback? onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryGreen),
      title: Text(text),
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      minLeadingWidth: 24,
    );
  }

  Widget _buildEmergencySection() {
    final emergencyHelplines = HelplineService.getEmergencyHelplines();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Text(
            'Emergency Helplines 🚨',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ),
        ...emergencyHelplines.map((helpline) => Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: Colors.red.shade50,
          child: ListTile(
            leading: Icon(Icons.warning, color: Colors.red),
            title: Text(
              helpline.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            subtitle: Text(helpline.description),
            trailing: IconButton(
              icon: Icon(Icons.phone, color: Colors.red),
              onPressed: () => _makePhoneCall(helpline.phone),
            ),
            onTap: () => _showHelplineDetails(helpline),
          ),
        )).toList(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Helpline & Support'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search helplines...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: _searchHelplines,
            ),
          ),

          // Emergency Section (always visible)
          _buildEmergencySection(),

          // Results/Categories
          Expanded(
            child: _isSearching
                ? _buildSearchResults()
                : _buildCategoriesList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_searchResults.isEmpty) {
      return Center(
        child: Text(
          'No helplines found',
          style: TextStyle(color: AppColors.textLight),
        ),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final helpline = _searchResults[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: _buildHelplineTile(helpline),
        );
      },
    );
  }

  Widget _buildCategoriesList() {
    return ListView.builder(
      itemCount: _categories.length,
      itemBuilder: (context, index) {
        final category = _categories[index];
        return _buildCategoryCard(category);
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}