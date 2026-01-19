
import 'package:flutter/material.dart';
import '../models/consultation_request.dart';

class ConsultationProvider extends ChangeNotifier {
  final nameController = TextEditingController();
  final academicController = TextEditingController();
  String? major;
  ConsultationType type = ConsultationType.career;

  ConsultationRequest buildRequest() {
    return ConsultationRequest(
      name: nameController.text.trim().isEmpty ? null : nameController.text.trim(),
      academicNumber: academicController.text.trim(),
      major: major ?? '',
      type: type,
      createdAt: DateTime.now(),
    );
  }

  bool validate() {
    return academicController.text.trim().isNotEmpty && (major?.isNotEmpty ?? false);
  }

  @override
  void dispose() {
    nameController.dispose();
    academicController.dispose();
    super.dispose();
  }
}
