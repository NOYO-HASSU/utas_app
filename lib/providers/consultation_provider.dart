import 'package:flutter/material.dart';
import '../models/consultation_request.dart';

class ConsultationProvider extends ChangeNotifier {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final studentIdController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();
  String? major;
  ConsultationType type = ConsultationType.career;
  DepartmentType? departmentType;

  ConsultationRequest buildRequest() {
    return ConsultationRequest(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      studentId: studentIdController.text.trim().isEmpty
          ? null
          : studentIdController.text.trim(),
      major: major ?? '',
      type: type,
      departmentType: departmentType,
      subject: subjectController.text.trim(),
      message: messageController.text.trim(),
      createdAt: DateTime.now(),
    );
  }

  bool validate() {
    return validateInfo() && validateMessage();
  }

  bool validateInfo() {
    return nameController.text.trim().isNotEmpty &&
        emailController.text.trim().isNotEmpty &&
        phoneController.text.trim().isNotEmpty &&
        (major?.isNotEmpty ?? false);
  }

  bool validateMessage() {
    return subjectController.text.trim().isNotEmpty &&
        messageController.text.trim().isNotEmpty;
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    studentIdController.clear();
    subjectController.clear();
    messageController.clear();
    major = null;
    type = ConsultationType.career;
    departmentType = null;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    studentIdController.dispose();
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }
}
