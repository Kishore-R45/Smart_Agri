import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/rounded_button.dart';
import '../widgets/crop_chip_input.dart';
import 'chatbot_page.dart';
import '../../services/auth_service.dart';

class FarmDetailsPage extends StatefulWidget {
  @override
  _FarmDetailsPageState createState() => _FarmDetailsPageState();
}

class _FarmDetailsPageState extends State<FarmDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _waterController = TextEditingController();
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

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Farm Details'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedSoil,
                decoration: InputDecoration(
                  labelText: 'Soil Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              SizedBox(height: 20),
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
              SizedBox(height: 20),
              CropChipInput(
                initialCrops: _crops,
                onCropsChanged: (crops) {
                  setState(() {
                    _crops = crops;
                  });
                },
              ),
              SizedBox(height: 32),
              RoundedButton(
                text: 'Save & Continue',
                isLoading: _isLoading,
                onPressed: () async {
                  if (_formKey.currentState!.validate() && _crops.isNotEmpty) {
                    setState(() => _isLoading = true);
                    
                    Map<String, dynamic> farmDetails = {
                      'soilType': _selectedSoil,
                      'waterAvailability': double.parse(_waterController.text),
                      'cropTypes': _crops,
                    };
                    
                    bool success = await AuthService.saveFarmDetails(farmDetails);
                    setState(() => _isLoading = false);
                    
                    if (success) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => ChatbotPage()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Failed to save details')),
                      );
                    }
                  } else if (_crops.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please add at least one crop')),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}