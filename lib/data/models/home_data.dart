class MemoryRoom {
  const MemoryRoom(this.name, this.memoryCount, this.image);

  final String name;
  final int memoryCount;
  final String image;
}

enum MemoryKind { photo, song, voice }

class FamilyMemory {
  const FamilyMemory({
    required this.from,
    required this.kind,
    required this.detail,
    required this.when,
    required this.avatar,
  });

  final String from;
  final MemoryKind kind;
  final String detail;
  final String when;
  final String avatar;
}

class HomeData {
  const HomeData({this.rooms = const [], this.familyMemories = const []});

  final List<MemoryRoom> rooms;
  final List<FamilyMemory> familyMemories;

  bool get isEmpty => rooms.isEmpty;
}
