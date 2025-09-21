import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class CropChipInput extends StatefulWidget {
  final List<String> initialCrops;
  final ValueChanged<List<String>> onCropsChanged;

  const CropChipInput({
    Key? key,
    required this.initialCrops,
    required this.onCropsChanged,
  }) : super(key: key);

  @override
  _CropChipInputState createState() => _CropChipInputState();
}

class _CropChipInputState extends State<CropChipInput> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _crops = [];

  @override
  void initState() {
    super.initState();
    _crops.addAll(widget.initialCrops);
  }

  void _addCrop(String crop) {
    if (crop.isNotEmpty && !_crops.contains(crop)) {
      setState(() {
        _crops.add(crop);
      });
      _controller.clear();
      widget.onCropsChanged(_crops);
    }
  }

  void _removeCrop(String crop) {
    setState(() {
      _crops.remove(crop);
    });
    widget.onCropsChanged(_crops);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Add Crop Type',
            labelStyle: TextStyle(color: AppColors.textLight),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            suffixIcon: IconButton(
              icon: Icon(Icons.add, color: AppColors.primaryGreen),
              onPressed: () => _addCrop(_controller.text.trim()),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          onSubmitted: (value) => _addCrop(value.trim()),
        ),
        SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _crops.map((crop) {
            return Chip(
              label: Text(crop),
              backgroundColor: AppColors.lightGreen.withOpacity(0.2),
              deleteIcon: Icon(Icons.close, size: 16),
              onDeleted: () => _removeCrop(crop),
            );
          }).toList(),
        ),
      ],
    );
  }
}