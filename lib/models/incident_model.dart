// One road incident shown on the dashboard
class IncidentModel {
  const IncidentModel({
    required this.title,
    required this.type,
    required this.location,
    required this.description,
    required this.status,
    required this.verification,
  });

  final String title;
  final String type;
  final String location;
  final String description;
  final String status;
  final String verification;
}
