enum ConsultationType { career, educational }

class ConsultationRequest {
  final String? name;
  final String academicNumber;
  final String major;
  final ConsultationType type;
  final DateTime createdAt;

  ConsultationRequest({
    required this.name,
    required this.academicNumber,
    required this.major,
    required this.type,
    required this.createdAt,
  });
}
