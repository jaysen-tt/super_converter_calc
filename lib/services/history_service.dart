import 'package:hive/hive.dart';

class HistoryItem {
  final String id;
  final DateTime timestamp;
  final String expression;
  final String sourceAmount;
  final String sourceUnit;
  final String targetAmount;
  final String targetUnit;
  final String category;

  HistoryItem({
    required this.id,
    required this.timestamp,
    required this.expression,
    required this.sourceAmount,
    required this.sourceUnit,
    required this.targetAmount,
    required this.targetUnit,
    required this.category,
  });

  // Convert to Map for easy Hive storage without code generation
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'expression': expression,
      'sourceAmount': sourceAmount,
      'sourceUnit': sourceUnit,
      'targetAmount': targetAmount,
      'targetUnit': targetUnit,
      'category': category,
    };
  }

  factory HistoryItem.fromMap(Map<dynamic, dynamic> map) {
    return HistoryItem(
      id: map['id'],
      timestamp: DateTime.parse(map['timestamp']),
      expression: map['expression'],
      sourceAmount: map['sourceAmount'],
      sourceUnit: map['sourceUnit'],
      targetAmount: map['targetAmount'],
      targetUnit: map['targetUnit'],
      category: map['category'],
    );
  }
}

class HistoryService {
  static const String _boxName = 'history_box';

  static Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  static Box get _box => Hive.box(_boxName);

  static List<HistoryItem> getHistory() {
    return _box.values
        .map((e) => HistoryItem.fromMap(e as Map))
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  static Future<void> addHistory(HistoryItem item) async {
    await _box.add(item.toMap());
  }

  static Future<void> deleteItem(String id) async {
    final Map<dynamic, dynamic> rawMap = _box.toMap();
    for (var key in rawMap.keys) {
      final value = rawMap[key] as Map;
      if (value['id'] == id) {
        await _box.delete(key);
        break;
      }
    }
  }

  static Future<void> clearHistory() async {
    await _box.clear();
  }
}

