
import 'package:flutter/material.dart';
import '../models/notification_item.dart';

class NotificationProvider extends ChangeNotifier {
  final List<NotificationItem> _items = [
    NotificationItem(title: 'Your consultation request CR-2024 has been received.', type: NotificationType.system),
    NotificationItem(title: 'Campus library will close early today at 4:00 PM.', type: NotificationType.alert),
    NotificationItem(title: 'Mid-term exam schedules have been published.', type: NotificationType.academic),
  ];

  List<NotificationItem> get items => List.unmodifiable(_items);

  int get unreadCount => _items.where((e) => !e.read).length;

  void markAllRead() {
    for (final i in _items) {
      i.read = true;
    }
    notifyListeners();
  }
}
