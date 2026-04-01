import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BibleReading {
  final String reference;
  final String book;
  final String description;

  const BibleReading({
    required this.reference,
    required this.book,
    required this.description,
  });
}

const _readingPlan = [
  // Week 1 - Creation & New Creation
  BibleReading(reference: 'Genesis 1', book: 'Old Testament', description: 'The Creation'),
  BibleReading(reference: 'Genesis 2', book: 'Old Testament', description: 'The Garden of Eden'),
  BibleReading(reference: 'Genesis 3', book: 'Old Testament', description: 'The Fall'),
  BibleReading(reference: 'Psalm 1', book: 'Psalms', description: 'The Blessed Man'),
  BibleReading(reference: 'Psalm 23', book: 'Psalms', description: 'The Lord is my Shepherd'),
  BibleReading(reference: 'Matthew 1', book: 'New Testament', description: 'The Genealogy of Jesus'),
  BibleReading(reference: 'Matthew 5', book: 'New Testament', description: 'The Beatitudes'),
  BibleReading(reference: 'Matthew 6', book: 'New Testament', description: 'The Lord\'s Prayer'),
  BibleReading(reference: 'John 1', book: 'New Testament', description: 'The Word became Flesh'),
  BibleReading(reference: 'John 3', book: 'New Testament', description: 'Born Again'),
  BibleReading(reference: 'Romans 1', book: 'New Testament', description: 'The Gospel'),
  BibleReading(reference: 'Romans 3', book: 'New Testament', description: 'Righteousness Through Faith'),
  BibleReading(reference: 'Romans 8', book: 'New Testament', description: 'Life in the Spirit'),
  BibleReading(reference: 'Hebrews 4', book: 'New Testament', description: 'The Word of God'),
  BibleReading(reference: 'Revelation 21', book: 'New Testament', description: 'The New Jerusalem'),
];

class BibleScreen extends StatefulWidget {
  const BibleScreen({super.key});

  @override
  State<BibleScreen> createState() => _BibleScreenState();
}

class _BibleScreenState extends State<BibleScreen> {
  final Map<int, bool> _checked = {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (int i = 0; i < _readingPlan.length; i++) {
        _checked[i] = prefs.getBool('bible_$i') ?? false;
      }
      _loaded = true;
    });
  }

  Future<void> _toggle(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final newVal = !(_checked[index] ?? false);
    setState(() => _checked[index] = newVal);
    await prefs.setBool('bible_$index', newVal);
  }

  Future<void> _resetAll() async {
    final prefs = await SharedPreferences.getInstance();
    for (int i = 0; i < _readingPlan.length; i++) {
      await prefs.setBool('bible_$i', false);
    }
    setState(() {
      for (int i = 0; i < _readingPlan.length; i++) {
        _checked[i] = false;
      }
    });
  }

  int get _completedCount => _checked.values.where((v) => v).length;

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final progress = _completedCount / _readingPlan.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bible Reading Plan'),
        actions: [
          TextButton(
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Reset Progress'),
                  content: const Text('Clear all your reading progress?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                    TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reset', style: TextStyle(color: Colors.red))),
                  ],
                ),
              );
              if (confirm == true) _resetAll();
            },
            child: const Text('Reset', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF003366), Color(0xFF0055AA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$_completedCount of ${_readingPlan.length} completed',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.white30,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),

          // Reading list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _readingPlan.length,
              itemBuilder: (context, index) {
                final reading = _readingPlan[index];
                final isDone = _checked[index] ?? false;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  color: isDone ? const Color(0xFFF0FFF4) : Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: isDone ? const Color(0xFF2E7D32).withOpacity(0.4) : Colors.grey.shade200,
                    ),
                  ),
                  child: CheckboxListTile(
                    value: isDone,
                    onChanged: (_) => _toggle(index),
                    activeColor: const Color(0xFF2E7D32),
                    title: Text(
                      reading.reference,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDone ? Colors.grey : Colors.black87,
                        decoration: isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(
                      reading.description,
                      style: TextStyle(
                        color: isDone ? Colors.grey : Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                    secondary: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF003366).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        reading.book,
                        style: const TextStyle(fontSize: 10, color: Color(0xFF003366)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
