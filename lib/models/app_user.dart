class AppUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final DateTime? privacyAcceptedAt;
  final int reminderHours;
  final bool gameReminders;
  final bool courtUpdates;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.privacyAcceptedAt,
    required this.reminderHours,
    required this.gameReminders,
    required this.courtUpdates,
  });

  bool get hasAcceptedPrivacy => privacyAcceptedAt != null;
  bool get isOwner => role == 'owner';
}

class AppNotification {
  final String id;
  final String kind;
  final String title;
  final String body;
  final bool read;
  final DateTime createdAt;

  const AppNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.read,
    required this.createdAt,
  });
}

class Announcement {
  final String title;
  final String message;
  final DateTime createdAt;
  const Announcement(this.title, this.message, this.createdAt);
}
