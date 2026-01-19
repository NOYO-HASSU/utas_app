
enum NotificationType { system, alert, academic }

class NotificationItem {
  final String title;
  final NotificationType type;
  bool read;

  NotificationItem({required this.title, required this.type, this.read = false});
}
