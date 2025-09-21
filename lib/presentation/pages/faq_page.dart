import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';

class FAQPage extends StatelessWidget {
  final List<FAQItem> faqs = [
    FAQItem(
      question: 'What are the best crops to grow in Kerala?',
      answer: 'Kerala is suitable for various crops including rice, coconut, rubber, spices, banana, and tapioca.',
    ),
    FAQItem(
      question: 'How often should I water my crops?',
      answer: 'Watering frequency depends on the crop type, soil type, and weather conditions. Generally, most crops need watering when the topsoil feels dry.',
    ),
    FAQItem(
      question: 'What is the best time to plant rice?',
      answer: 'The ideal time for rice planting in Kerala is during the monsoon season (June-July) for the main crop.',
    ),
    FAQItem(
      question: 'How can I prevent pest attacks?',
      answer: 'Use integrated pest management techniques including biological controls, proper spacing, and organic pesticides.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Frequently Asked Questions'),
        backgroundColor: AppColors.primaryGreen,
      ),
      body: ListView.builder(
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ExpansionTile(
              title: Text(
                faq.question,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(faq.answer),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}