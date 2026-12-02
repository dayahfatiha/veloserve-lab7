import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference _servicesRef =
      FirebaseFirestore.instance.collection('services');

  // READ: Real-time stream of services
  Stream<List<ServiceItem>> getServicesStream() {
    return _servicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ServiceItem.fromFirestore(doc))
            .toList());
  }

  // CREATE: Add a new service
  Future<void> addService({
    required String title,
    required String description,
    required String iconKey,
  }) async {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? 'unknown';
    await _servicesRef.add({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'createdBy': userEmail,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // UPDATE: Edit an existing service
  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _servicesRef.doc(id).update({
      'title': title.trim(),
      'description': description.trim(),
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // DELETE: Remove a service
  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}