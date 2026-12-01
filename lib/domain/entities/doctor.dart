/// A prescribing doctor, kept entirely on the device.
class Doctor {
  const Doctor({
    this.id,
    required this.name,
    this.specialty = '',
    this.clinic = '',
    this.phone = '',
    this.address = '',
    this.notes = '',
    required this.createdAt,
  });

  final int? id;
  final String name;
  final String specialty;
  final String clinic;
  final String phone;
  final String address;
  final String notes;
  final DateTime createdAt;

  String get initials {
    final List<String> parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((String part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    if (parts.length == 1) {
      return parts.first.characters(2).toUpperCase();
    }
    return '${parts.first.characters(1)}${parts.last.characters(1)}'
        .toUpperCase();
  }

  Doctor copyWith({
    int? id,
    String? name,
    String? specialty,
    String? clinic,
    String? phone,
    String? address,
    String? notes,
    DateTime? createdAt,
  }) {
    return Doctor(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      clinic: clinic ?? this.clinic,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

/// Two-character extraction that is safe for Arabic and Latin names.
extension on String {
  String characters(int count) {
    return runes
        .take(count)
        .map((int rune) => String.fromCharCode(rune))
        .join();
  }
}
