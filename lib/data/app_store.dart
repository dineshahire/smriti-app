import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/home_data.dart';

/// Everything the app knows, saved on this phone. A backend can replace this
/// later without the screens changing.
class AppStore extends ChangeNotifier {
  static const _key = 'smriti.v1';

  SharedPreferences? _prefs;

  String userName = 'Dinesh';
  List<MemoryRoom> rooms = _sampleRooms();
  List<FamilyMemory> inbox = _sampleInbox();

  /// Newest first.
  List<Visit> visits = _sampleVisits();

  /// A half-finished "Create Room", kept for "Save and finish later".
  Map<String, dynamic>? draft;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    final saved = _prefs!.getString(_key);
    if (saved == null) return;
    try {
      final json = jsonDecode(saved) as Map<String, dynamic>;
      userName = json['userName'] as String;
      rooms = [
        for (final r in json['rooms'] as List)
          MemoryRoom.fromJson(r as Map<String, dynamic>),
      ];
      inbox = [
        for (final m in json['inbox'] as List)
          FamilyMemory.fromJson(m as Map<String, dynamic>),
      ];
      visits = [
        for (final v in json['visits'] as List)
          Visit.fromJson(v as Map<String, dynamic>),
      ];
      draft = json['draft'] as Map<String, dynamic>?;
    } catch (error) {
      debugPrint('Could not read saved data: $error');
    }
  }

  void _changed() {
    notifyListeners();
    _prefs?.setString(
      _key,
      jsonEncode({
        'userName': userName,
        'rooms': [for (final r in rooms) r.toJson()],
        'inbox': [for (final m in inbox) m.toJson()],
        'visits': [for (final v in visits) v.toJson()],
        'draft': draft,
      }),
    );
  }

  static String newId() => DateTime.now().microsecondsSinceEpoch.toString();

  MemoryRoom? room(String id) {
    for (final r in rooms) {
      if (r.id == id) return r;
    }
    return null;
  }

  /// Copies a picked or captured picture somewhere Android will not clear.
  Future<String> keepImage(String path) async {
    if (path.startsWith('assets/')) return path;
    final folder = await getApplicationDocumentsDirectory();
    if (path.startsWith(folder.path)) return path;
    final extension = path.contains('.') ? path.split('.').last : 'jpg';
    final copy = await File(path).copy('${folder.path}/${newId()}.$extension');
    return copy.path;
  }

  void setUserName(String name) {
    userName = name;
    _changed();
  }

  void addRoom(MemoryRoom room) {
    rooms = [room, ...rooms];
    draft = null;
    _changed();
  }

  void deleteRoom(String id) {
    rooms = [...rooms.where((r) => r.id != id)];
    _changed();
  }

  void addMemory(String roomId, Memory memory) {
    room(roomId)?.memories.insert(0, memory);
    _changed();
  }

  void deleteMemory(String roomId, String memoryId) {
    room(roomId)?.memories.removeWhere((m) => m.id == memoryId);
    _changed();
  }

  /// Puts a relative's memory into a room.
  void acceptFamily(FamilyMemory item, String roomId) {
    inbox = [...inbox.where((m) => m.id != item.id)];
    addMemory(
      roomId,
      Memory(id: newId(), kind: item.kind, text: item.detail, from: item.from),
    );
  }

  void dismissFamily(String id) {
    inbox = [...inbox.where((m) => m.id != id)];
    _changed();
  }

  void saveDraft(Map<String, dynamic>? value) {
    draft = value;
    _changed();
  }

  /// Puts the sample data back, or clears it to see the first-time screen.
  void reset({bool empty = false}) {
    rooms = empty ? [] : _sampleRooms();
    inbox = empty ? [] : _sampleInbox();
    visits = empty ? [] : _sampleVisits();
    draft = null;
    _changed();
  }

  static List<MemoryRoom> _sampleRooms() => [
    MemoryRoom(
      id: 'kitchen',
      name: 'Old Kitchen, Malad',
      year: '1995',
      builtFrom: 'Phone scan',
      cover: 'assets/images/kitchen_photo.png',
      photos: ['assets/images/kitchen_photo.png'],
      memories: [
        Memory(
          id: 'k1',
          kind: MemoryKind.song,
          text: 'The radio song she hummed while cooking',
        ),
        Memory(
          id: 'k2',
          kind: MemoryKind.voice,
          text: 'Voice note about Sunday lunch',
          from: 'Priya',
        ),
        Memory(
          id: 'k3',
          kind: MemoryKind.note,
          text: 'The steel dabba of laddoos on the top shelf',
        ),
      ],
    ),
    MemoryRoom(
      id: 'garden',
      name: "Grandma's Garden",
      year: '1988',
      builtFrom: 'Your photos',
      cover: 'assets/images/garden.png',
      photos: ['assets/images/garden.png'],
      memories: [
        Memory(
          id: 'g1',
          kind: MemoryKind.note,
          text: 'Jasmine by the gate, picked every evening',
        ),
      ],
    ),
  ];

  void addVisit(Visit visit) {
    visits = [visit, ...visits];
    _changed();
  }

  static List<Visit> _sampleVisits() => [
    Visit(
      roomId: 'kitchen',
      date: DateTime.now().subtract(const Duration(days: 1)),
      minutes: 12,
      feeling: 'At ease',
      note: 'She smiled at the old radio.',
    ),
  ];

  static List<FamilyMemory> _sampleInbox() => [
    FamilyMemory(
      id: 'f1',
      from: 'Priya',
      kind: MemoryKind.voice,
      detail: 'Voice note · 0:24',
      when: '2h ago',
      avatar: 'assets/images/avatar_priya.png',
    ),
    FamilyMemory(
      id: 'f2',
      from: 'Rohan',
      kind: MemoryKind.photo,
      detail: 'Photo · Diwali 1998',
      when: 'Yesterday',
      avatar: 'assets/images/avatar_rohan.png',
    ),
  ];
}

final store = AppStore();
