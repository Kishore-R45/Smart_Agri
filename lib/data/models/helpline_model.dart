class HelplineCategory {
  final String id;
  final String title;
  final String icon;
  final List<Helpline> helplines;

  HelplineCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.helplines,
  });
}

class Helpline {
  final String id;
  final String name;
  final String description;
  final String phone;
  final String email;
  final String website;
  final String address;
  final List<String> services;
  final String category;
  final bool isEmergency;

  Helpline({
    required this.id,
    required this.name,
    required this.description,
    required this.phone,
    required this.email,
    required this.website,
    required this.address,
    required this.services,
    required this.category,
    this.isEmergency = false,
  });
}