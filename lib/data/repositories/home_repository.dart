import '../models/home_data.dart';

/// Screens depend on this, so a real backend can replace the mock later.
abstract interface class HomeRepository {
  HomeData populated();
  HomeData empty();
}

class MockHomeRepository implements HomeRepository {
  const MockHomeRepository();

  @override
  HomeData empty() => const HomeData();

  @override
  HomeData populated() => const HomeData(
    rooms: [
      MemoryRoom('Old Kitchen, Malad', 12, 'assets/images/kitchen_photo.png'),
      MemoryRoom("Grandma's Garden", 7, 'assets/images/garden.png'),
    ],
    familyMemories: [
      FamilyMemory(
        from: 'Priya',
        kind: MemoryKind.voice,
        detail: 'Voice note · 0:24',
        when: '2h ago',
        avatar: 'assets/images/avatar_priya.png',
      ),
      FamilyMemory(
        from: 'Rohan',
        kind: MemoryKind.photo,
        detail: 'Photo · Diwali 1998',
        when: 'Yesterday',
        avatar: 'assets/images/avatar_rohan.png',
      ),
    ],
  );
}
