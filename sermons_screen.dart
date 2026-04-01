import 'package:flutter/material.dart';

/// NOTE: In production, integrate just_audio package for real playback.
/// Add to pubspec.yaml: just_audio: ^0.9.36
/// This screen uses a mock player UI that mirrors real just_audio usage.

class Sermon {
  final String title;
  final String preacher;
  final String date;
  final String scripture;
  final String duration;
  final String audioUrl; // e.g. asset path or remote URL

  const Sermon({
    required this.title,
    required this.preacher,
    required this.date,
    required this.scripture,
    required this.duration,
    required this.audioUrl,
  });
}

const _sermons = [
  Sermon(
    title: "You're So You",
    preacher: 'Pastor Ackson',
    date: 'August 17, 2025',
    scripture: 'Psalm 139',
    duration: '42:15',
    audioUrl: 'sermons/youre_so_you.mp3',
  ),
  Sermon(
    title: 'Matthew 5: The Beatitudes',
    preacher: 'Pastor Wiza',
    date: 'August 10, 2025',
    scripture: 'Matthew 5:1–12',
    duration: '55:30',
    audioUrl: 'sermons/matthew5.mp3',
  ),
  Sermon(
    title: 'Grace Upon Grace',
    preacher: 'Pastor Ackson',
    date: 'August 3, 2025',
    scripture: 'John 1:16',
    duration: '48:00',
    audioUrl: 'sermons/grace_upon_grace.mp3',
  ),
  Sermon(
    title: 'The Great Commission',
    preacher: 'Pastor Wiza',
    date: 'July 27, 2025',
    scripture: 'Matthew 28:16–20',
    duration: '50:10',
    audioUrl: 'sermons/great_commission.mp3',
  ),
  Sermon(
    title: 'Walking by Faith',
    preacher: 'Pastor Ackson',
    date: 'July 20, 2025',
    scripture: '2 Corinthians 5:7',
    duration: '44:22',
    audioUrl: 'sermons/walking_by_faith.mp3',
  ),
];

class SermonsScreen extends StatefulWidget {
  const SermonsScreen({super.key});

  @override
  State<SermonsScreen> createState() => _SermonsScreenState();
}

class _SermonsScreenState extends State<SermonsScreen> {
  int? _playingIndex;
  bool _isPlaying = false;
  double _progress = 0.0;

  void _togglePlay(int index) {
    setState(() {
      if (_playingIndex == index) {
        _isPlaying = !_isPlaying;
      } else {
        _playingIndex = index;
        _isPlaying = true;
        _progress = 0.0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sermons'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Now Playing bar
          if (_playingIndex != null)
            _NowPlayingBar(
              sermon: _sermons[_playingIndex!],
              isPlaying: _isPlaying,
              progress: _progress,
              onToggle: () => _togglePlay(_playingIndex!),
              onClose: () => setState(() { _playingIndex = null; _isPlaying = false; }),
            ),

          // Sermon list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _sermons.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final sermon = _sermons[index];
                final isActive = _playingIndex == index;
                return _SermonCard(
                  sermon: sermon,
                  isActive: isActive,
                  isPlaying: isActive && _isPlaying,
                  onTap: () => _togglePlay(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SermonCard extends StatelessWidget {
  final Sermon sermon;
  final bool isActive;
  final bool isPlaying;
  final VoidCallback onTap;

  const _SermonCard({
    required this.sermon,
    required this.isActive,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFEEF4FF) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? const Color(0xFF003366) : Colors.grey.shade200,
          width: isActive ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF003366),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          sermon.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive ? const Color(0xFF003366) : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('${sermon.preacher} · ${sermon.date}'),
            Text(
              sermon.scripture,
              style: const TextStyle(color: Color(0xFF0055AA), fontSize: 12),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.headphones, size: 14, color: Colors.grey),
            const SizedBox(height: 2),
            Text(sermon.duration, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _NowPlayingBar extends StatelessWidget {
  final Sermon sermon;
  final bool isPlaying;
  final double progress;
  final VoidCallback onToggle;
  final VoidCallback onClose;

  const _NowPlayingBar({
    required this.sermon,
    required this.isPlaying,
    required this.progress,
    required this.onToggle,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF003366),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sermon.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      sermon.preacher,
                      style: const TextStyle(color: Colors.white60, fontSize: 11),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(isPlaying ? Icons.pause_circle : Icons.play_circle,
                    color: Colors.white, size: 36),
                onPressed: onToggle,
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white60, size: 20),
                onPressed: onClose,
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white30,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        ],
      ),
    );
  }
}
