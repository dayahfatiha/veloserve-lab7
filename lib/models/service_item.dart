import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceIconOption {
  final String key;
  final String label;
  final IconData icon;

  const ServiceIconOption(this.key, this.label, this.icon);
}

const List<ServiceIconOption> kServiceIcons = [
  ServiceIconOption('build', 'Repair', Icons.build_rounded),
  ServiceIconOption('code', 'Software', Icons.code_rounded),
  ServiceIconOption('cloud', 'Cloud', Icons.cloud_done_rounded),
  ServiceIconOption('security', 'Security', Icons.shield_rounded),
  ServiceIconOption('design', 'Design', Icons.palette_rounded),
  ServiceIconOption('support', 'Support', Icons.support_agent_rounded),
  ServiceIconOption('delivery', 'Delivery', Icons.local_shipping_rounded),
  ServiceIconOption('cleaning', 'Care', Icons.cleaning_services_rounded),
];

IconData getServiceIcon(String key) {
  for (final option in kServiceIcons) {
    if (option.key == key) return option.icon;
  }
  return Icons.miscellaneous_services_rounded;
}

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;
  final String createdBy;

  ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    required this.createdBy,
  });

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      iconKey: data['iconKey'] ?? 'build',
      createdBy: data['createdBy'] ?? '',
    );
  }
}