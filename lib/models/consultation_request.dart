enum ConsultationType { career, educational }

enum DepartmentType { careerGuidance, graduateFollowUp, jobTraining }

class ConsultationRequest {
  final String name;
  final String email;
  final String phoneNumber;
  final String? studentId;
  final String major;
  final ConsultationType type;
  final DepartmentType? departmentType;
  final String subject;
  final String message;
  final DateTime createdAt;

  ConsultationRequest({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.studentId,
    required this.major,
    required this.type,
    required this.departmentType,
    required this.subject,
    required this.message,
    required this.createdAt,
  });
}
