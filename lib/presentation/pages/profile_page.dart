import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/colors.dart';
import '../providers/auth_provider.dart';
import '../widgets/crop_chip_input.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/rounded_button.dart';
import 'login_page.dart';
import '../../services/location_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _waterController;
  late TextEditingController _locationController;
  String? _selectedSoil;
  List<String> _crops = [];

  final List<String> soilTypes = [
    'Alluvial Soil',
    'Black Soil',
    'Red Soil',
    'Laterite Soil',
    'Mountainous Soil',
    'Desert Soil',
    'Saline Soil',
    'Peaty Soil',
    'Forest Soil',
  ];
  Future<void> _refreshLocation() async {
  final authProvider = Provider.of<AuthProvider>(context, listen: false);
  
  try {
    authProvider.setLocating(true);
    
    final hasPermission = await LocationService.requestLocationPermission();
    if (!hasPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Location permission denied')),
      );
      return;
    }

    final position = await LocationService.getCurrentLocation();
    if (position != null) {
      final address = await LocationService.getAddressFromCoordinates(
        position.latitude,
        position.longitude,
      );

      authProvider.updateUserLocation(
        address,
        position.latitude,
        position.longitude,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Location updated: $address')),
      );
    }
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error updating location: $e')),
    );
  } finally {
    authProvider.setLocating(false);
  }
}

  @override
  void initState() {
    super.initState();
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    _nameController = TextEditingController(text: authProvider.user?.name ?? '');
    _waterController = TextEditingController(
        text: authProvider.user?.waterAvailability.toString() ?? '0');
    _locationController = TextEditingController(text: authProvider.user?.location ?? '');
    _selectedSoil = authProvider.user?.soilType.isNotEmpty == true 
        ? authProvider.user?.soilType 
        : null;
    _crops = authProvider.user?.cropTypes ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Settings'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildProfileHeader(authProvider),
              const SizedBox(height: 24),
              CustomTextField(
                label: 'Full Name',
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedSoil,
                decoration: InputDecoration(
                  labelText: 'Soil Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: soilTypes.map((String soil) {
                  return DropdownMenuItem<String>(
                    value: soil,
                    child: Text(soil),
                  );
                }).toList(),
                onChanged: (String? value) {
                  setState(() {
                    _selectedSoil = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select soil type';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Water Availability (mm/year)',
                keyboardType: TextInputType.number,
                controller: _waterController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter water availability';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Location',
                controller: _locationController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Crop Types',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 8),
              CropChipInput(
                initialCrops: _crops,
                onCropsChanged: (crops) {
                  setState(() {
                    _crops = crops;
                  });
                },
              ),
              const SizedBox(height: 32),
              RoundedButton(
                text: 'Save Changes',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Update user data
                    final updatedUser = authProvider.user!.copyWith(
                      name: _nameController.text,
                      soilType: _selectedSoil!,
                      waterAvailability: double.parse(_waterController.text),
                      cropTypes: _crops,
                      location: _locationController.text,
                    );
                    authProvider.setUser(updatedUser);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Profile updated successfully')),
                    );
                  }
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  authProvider.logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  // Add this to the _buildProfileHeader method:
Widget _buildProfileHeader(AuthProvider authProvider) {
  return Column(
    children: [
      CircleAvatar(
        radius: 50,
        backgroundColor: AppColors.primaryGreen,
        child: Icon(
          Icons.person,
          size: 50,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 16),
      Text(
        authProvider.user?.name ?? 'User',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      Text(
        authProvider.user?.phone ?? '',
        style: TextStyle(
          fontSize: 16,
          color: AppColors.textLight,
        ),
      ),
      const SizedBox(height: 8),
      // Add location display
      if (authProvider.user?.location?.isNotEmpty ?? false)
        Column(
          children: [
            Icon(Icons.location_on, size: 16, color: AppColors.primaryGreen),
            SizedBox(width: 4),
            Text(
              authProvider.user!.location!,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      // Add refresh location button
      ElevatedButton.icon(
        onPressed: _refreshLocation,
        icon: Icon(Icons.refresh, size: 16),
        label: Text('Refresh Location'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightGreen,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
      ),
    ],
  );
}
}