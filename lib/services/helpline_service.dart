import '../data/models/helpline_model.dart';
class HelplineService {
  static List<HelplineCategory> getHelplineCategories() {
    return [
      // Government Schemes Helpline
      HelplineCategory(
        id: 'govt_schemes',
        title: 'Government Schemes',
        icon: '🏛️',
        helplines: [
          Helpline(
            id: 'pm_kisan',
            name: 'PM-KISAN Helpline',
            description: 'Central Government Scheme for Financial Assistance to Farmers',
            phone: '1800-180-1551',
            email: 'pmkisan-ict@gov.in',
            website: 'https://pmkisan.gov.in',
            address: 'Ministry of Agriculture, New Delhi',
            services: ['Financial Assistance', 'Farmer Support', 'Scheme Information'],
            category: 'Government Schemes',
            isEmergency: false,
          ),
          Helpline(
            id: 'kerala_agri',
            name: 'Kerala Agriculture Department Helpline',
            description: 'State Government Agriculture Support',
            phone: '0471-2331639',
            email: 'agri@kerala.gov.in',
            website: 'https://agriculture.kerala.gov.in',
            address: 'Agriculture Directorate, Thiruvananthapuram',
            services: ['Crop Advisory', 'Subsidy Information', 'Technical Support'],
            category: 'Government Schemes',
            isEmergency: false,
          ),
        ],
      ),

      // NGO Helplines
      HelplineCategory(
        id: 'ngo_helplines',
        title: 'NGO Support',
        icon: '🤝',
        helplines: [
          Helpline(
            id: 'greenpeace_india',
            name: 'Greenpeace India - Sustainable Agriculture',
            description: 'Promoting sustainable farming practices',
            phone: '080-4115-4981',
            email: 'info.in@greenpeace.org',
            website: 'https://www.greenpeace.org/india',
            address: 'Bengaluru, Karnataka',
            services: ['Organic Farming', 'Sustainable Practices', 'Farmer Training'],
            category: 'NGO Support',
            isEmergency: false,
          ),
          Helpline(
            id: 'seva_kerala',
            name: 'SEVA Kerala - Farmer Support',
            description: 'Non-profit organization supporting Kerala farmers',
            phone: '0484-235-1234',
            email: 'info@sevakerala.org',
            website: 'https://www.sevakerala.org',
            address: 'Kochi, Kerala',
            services: ['Farmer Welfare', 'Training Programs', 'Market Linkages'],
            category: 'NGO Support',
            isEmergency: false,
          ),
        ],
      ),

      // Emergency Helplines
      HelplineCategory(
        id: 'emergency_helplines',
        title: 'Emergency Support',
        icon: '🚨',
        helplines: [
          Helpline(
            id: 'crop_emergency',
            name: 'Crop Emergency Helpline',
            description: '24/7 support for crop diseases and emergencies',
            phone: '1800-180-1552',
            email: 'cropemergency@kerala.gov.in',
            website: 'https://agriculture.kerala.gov.in/emergency',
            address: 'Kerala Agriculture Department',
            services: ['Crop Disease', 'Pest Control', 'Emergency Advisory'],
            category: 'Emergency Support',
            isEmergency: true,
          ),
          Helpline(
            id: 'farmer_distress',
            name: 'Farmer Distress Helpline',
            description: 'Psychological and emotional support for farmers',
            phone: '14400',
            email: 'farmercare@kerala.gov.in',
            website: '',
            address: 'Kerala Mental Health Authority',
            services: ['Counseling', 'Mental Health Support', 'Crisis Intervention'],
            category: 'Emergency Support',
            isEmergency: true,
          ),
        ],
      ),

      // Technical Support
      HelplineCategory(
        id: 'technical_support',
        title: 'Technical Support',
        icon: '🔧',
        helplines: [
          Helpline(
            id: 'agri_tech',
            name: 'Agricultural Technology Support',
            description: 'Technical guidance for modern farming equipment',
            phone: '0471-255-1234',
            email: 'agritech@kerala.gov.in',
            website: 'https://agritech.kerala.gov.in',
            address: 'Kerala Agricultural Technology Mission',
            services: ['Equipment Guidance', 'Technology Adoption', 'Modern Farming'],
            category: 'Technical Support',
            isEmergency: false,
          ),
          Helpline(
            id: 'soil_health',
            name: 'Soil Health Advisory',
            description: 'Soil testing and health management support',
            phone: '0471-255-5678',
            email: 'soilhealth@kerala.gov.in',
            website: '',
            address: 'Kerala Soil Survey Department',
            services: ['Soil Testing', 'Fertilizer Advice', 'Land Management'],
            category: 'Technical Support',
            isEmergency: false,
          ),
        ],
      ),

      // Market & Price Information
      HelplineCategory(
        id: 'market_info',
        title: 'Market Information',
        icon: '📊',
        helplines: [
          Helpline(
            id: 'market_prices',
            name: 'Crop Price Information',
            description: 'Real-time market prices and trends',
            phone: '15545',
            email: 'marketinfo@kerala.gov.in',
            website: 'https://keralamarket.gov.in',
            address: 'Kerala Market Intelligence Cell',
            services: ['Price Updates', 'Market Trends', 'Trading Information'],
            category: 'Market Information',
            isEmergency: false,
          ),
          Helpline(
            id: 'export_support',
            name: 'Agricultural Export Promotion',
            description: 'Support for export-oriented farming',
            phone: '0471-233-4567',
            email: 'agexport@kerala.gov.in',
            website: 'https://export.kerala.gov.in',
            address: 'Kerala Export Promotion Council',
            services: ['Export Guidance', 'Quality Standards', 'International Markets'],
            category: 'Market Information',
            isEmergency: false,
          ),
        ],
      ),
    ];
  }

  static List<Helpline> getAllHelplines() {
    return getHelplineCategories().expand((category) => category.helplines).toList();
  }

  static List<Helpline> getEmergencyHelplines() {
    return getAllHelplines().where((helpline) => helpline.isEmergency).toList();
  }

  static List<Helpline> searchHelplines(String query) {
    final lowerQuery = query.toLowerCase();
    return getAllHelplines().where((helpline) {
      return helpline.name.toLowerCase().contains(lowerQuery) ||
          helpline.description.toLowerCase().contains(lowerQuery) ||
          helpline.services.any((service) => service.toLowerCase().contains(lowerQuery)) ||
          helpline.category.toLowerCase().contains(lowerQuery);
    }).toList();
  }
}