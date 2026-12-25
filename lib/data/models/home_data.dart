enum MemoryKind { photo, note, song, voice }

class Memory {
  Memory({
    required this.id,
    required this.kind,
    required this.text,
    this.image,
    this.from = 'You',
  });

  final String id;
  final MemoryKind kind;
  final String text;

  /// An asset path, or a file saved on this phone.
  final String? image;
  final String from;

  Map<String, dynamic> toJson() => {
    'id': id,
    'kind': kind.name,
    'text': text,
    'image': image,
    'from': from,
  };

  factory Memory.fromJson(Map<String, dynamic> json) => Memory(
    id: json['id'] as String,
    kind: MemoryKind.values.byName(json['kind'] as String),
    text: json['text'] as String,
    image: json['image'] as String?,
    from: json['from'] as String,
  );
}

class MemoryRoom {
  MemoryRoom({
    required this.id,
    required this.name,
    required this.year,
    required this.builtFrom,
    required this.cover,
    List<String>? photos,
    List<Memory>? memories,
  }) : photos = photos ?? [],
       memories = memories ?? [];

  final String id;
  final String name;
  final String year;
  final String builtFrom;
  final String cover;

  /// Pictures of the room itself, from the scan or the upload.
  final List<String> photos;
  final List<Memory> memories;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'year': year,
    'builtFrom': builtFrom,
    'cover': cover,
    'photos': photos,
    'memories': [for (final m in memories) m.toJson()],
  };

  factory MemoryRoom.fromJson(Map<String, dynamic> json) => MemoryRoom(
    id: json['id'] as String,
    name: json['name'] as String,
    year: json['year'] as String,
    builtFrom: json['builtFrom'] as String,
    cover: json['cover'] as String,
    photos: List<String>.from(json['photos'] as List),
    memories: [
      for (final m in json['memories'] as List)
        Memory.fromJson(m as Map<String, dynamic>),
    ],
  );
}

/// Something a relative sent that has not been added to a room yet.
class FamilyMemory {
  FamilyMemory({
    required this.id,
    required this.from,
    required this.kind,
    required this.detail,
    required this.when,
    required this.avatar,
  });

  final String id;
  final String from;
  final MemoryKind kind;
  final String detail;
  final String when;
  final String avatar;

  Map<String, dynamic> toJson() => {
    'id': id,
    'from': from,
    'kind': kind.name,
    'detail': detail,
    'when': when,
    'avatar': avatar,
  };

  factory FamilyMemory.fromJson(Map<String, dynamic> json) => FamilyMemory(
    id: json['id'] as String,
    from: json['from'] as String,
    kind: MemoryKind.values.byName(json['kind'] as String),
    detail: json['detail'] as String,
    when: json['when'] as String,
    avatar: json['avatar'] as String,
  );
}

/// One finished visit with Mom.
class Visit {
  Visit({
    required this.roomId,
    required this.date,
    required this.minutes,
    required this.feeling,
    this.note = '',
  });

  final String roomId;
  final DateTime date;
  final int minutes;
  final String feeling;
  final String note;

  Map<String, dynamic> toJson() => {
    'roomId': roomId,
    'date': date.toIso8601String(),
    'minutes': minutes,
    'feeling': feeling,
    'note': note,
  };

  factory Visit.fromJson(Map<String, dynamic> json) => Visit(
    roomId: json['roomId'] as String,
    date: DateTime.parse(json['date'] as String),
    minutes: json['minutes'] as int,
    feeling: json['feeling'] as String,
    note: json['note'] as String,
  );
}
