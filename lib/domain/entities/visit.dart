/// A locally stored prescription photo belonging to a visit.
class VisitPhoto {
  const VisitPhoto({
    this.id,
    required this.visitId,
    required this.path,
    required this.position,
  });

  final int? id;
  final int visitId;
  final String path;
  final int position;

  VisitPhoto copyWith({int? id, int? visitId, String? path, int? position}) {
    return VisitPhoto(
      id: id ?? this.id,
      visitId: visitId ?? this.visitId,
      path: path ?? this.path,
      position: position ?? this.position,
    );
  }
}

/// A doctor's visit, its notes, photos, and optional next appointment.
class Visit {
  const Visit({
    this.id,
    required this.doctorId,
    required this.date,
    this.reason = '',
    this.notes = '',
    this.nextVisitDate,
    this.photos = const <VisitPhoto>[],
    required this.createdAt,
  });

  final int? id;
  final int doctorId;
  final DateTime date;
  final String reason;
  final String notes;
  final DateTime? nextVisitDate;
  final List<VisitPhoto> photos;
  final DateTime createdAt;

  Visit copyWith({
    int? id,
    int? doctorId,
    DateTime? date,
    String? reason,
    String? notes,
    DateTime? nextVisitDate,
    bool clearNextVisit = false,
    List<VisitPhoto>? photos,
    DateTime? createdAt,
  }) {
    return Visit(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      date: date ?? this.date,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      nextVisitDate: clearNextVisit
          ? null
          : (nextVisitDate ?? this.nextVisitDate),
      photos: photos ?? this.photos,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
