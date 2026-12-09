class EventRegistration {
  final int id;
  final String studentName;
  final String eventName;
  final String description;
  final bool isRegistered;
  final double latitude;
  final double longitude;

  const EventRegistration({
    required this.id,
    required this.studentName,
    required this.eventName,
    required this.description,
    required this.isRegistered,
    required this.latitude,
    required this.longitude,
  });

  /// Mendukung 2 format:
  /// - API jsonplaceholder: {id, title, body}
  /// - File lokal events.json: {id, studentName, eventName, ...}
  factory EventRegistration.fromJson(Map<String, dynamic> json) {
    return EventRegistration(
      id: (json['id'] as num).toInt(),
      studentName: (json['studentName'] ?? '') as String,
      eventName: (json['eventName'] ?? json['title'] ?? '') as String,
      description: (json['description'] ?? json['body'] ?? '') as String,
      isRegistered: (json['isRegistered'] ?? false) as bool,
      latitude: ((json['latitude'] ?? 0) as num).toDouble(),
      longitude: ((json['longitude'] ?? 0) as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'studentName': studentName,
        'eventName': eventName,
        'description': description,
        'isRegistered': isRegistered,
        'latitude': latitude,
        'longitude': longitude,
      };

  EventRegistration copyWith({
    String? studentName,
    bool? isRegistered,
    double? latitude,
    double? longitude,
  }) {
    return EventRegistration(
      id: id,
      studentName: studentName ?? this.studentName,
      eventName: eventName,
      description: description,
      isRegistered: isRegistered ?? this.isRegistered,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

/// Menghitung jumlah kegiatan yang berstatus isRegistered == true
int countRegistered(List<EventRegistration> events) =>
    events.where((e) => e.isRegistered).length;
