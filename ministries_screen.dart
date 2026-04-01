import 'package:flutter/material.dart';

class Ministry {
  final String name;
  final String leader;
  final String description;
  final String meetingTime;
  final IconData icon;
  final Color color;

  const Ministry({
    required this.name,
    required this.leader,
    required this.description,
    required this.meetingTime,
    required this.icon,
    required this.color,
  });
}

const _ministries = [
  Ministry(
    name: 'Youth & Teens',
    leader: 'Youth Pastor',
    description: 'A dynamic ministry for young people aged 13–25, focused on discipleship, worship, and applying God\'s Word to everyday life.',
    meetingTime: 'Fridays at 5:30 PM',
    icon: Icons.people_alt,
    color: Color(0xFFC62828),
  ),
  Ministry(
    name: "Women's Fellowship",
    leader: "Women's Ministry Leader",
    description: 'Women of all ages come together to study scripture, pray, and grow in faith, encouraging one another to walk worthy of their calling.',
    meetingTime: '1st Saturday at 10:00 AM',
    icon: Icons.favorite,
    color: Color(0xFFAD1457),
  ),
  Ministry(
    name: "Men's Discipleship",
    leader: "Men's Ministry Leader",
    description: 'Men gathering to study the Bible, sharpen one another, and become godly husbands, fathers, and leaders in the church and community.',
    meetingTime: '2nd Saturday at 7:00 AM',
    icon: Icons.person,
    color: Color(0xFF1565C0),
  ),
  Ministry(
    name: 'Worship Team',
    leader: 'Worship Leader',
    description: 'Serving the church through music and song, leading the congregation into the presence of God with excellence and humility.',
    meetingTime: 'Rehearsals: Saturdays at 4:00 PM',
    icon: Icons.music_note,
    color: Color(0xFF6A1B9A),
  ),
  Ministry(
    name: 'Outreach & Missions',
    leader: 'Outreach Coordinator',
    description: 'Reaching the lost in Ndola and beyond — through street evangelism, community service, and support for gospel-centered missions work.',
    meetingTime: 'Last Saturday at 8:00 AM',
    icon: Icons.volunteer_activism,
    color: Color(0xFFE65100),
  ),
];

class MinistriesScreen extends StatelessWidget {
  const MinistriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ministries')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF003366), Color(0xFF0055AA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Get Involved',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Every member is a minister. Find where you can serve and grow.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          ..._ministries.map((m) => _MinistryCard(ministry: m)),
        ],
      ),
    );
  }
}

class _MinistryCard extends StatefulWidget {
  final Ministry ministry;
  const _MinistryCard({required this.ministry});

  @override
  State<_MinistryCard> createState() => _MinistryCardState();
}

class _MinistryCardState extends State<_MinistryCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final m = widget.ministry;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _expanded = !_expanded),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: m.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(m.icon, color: m.color),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(m.meetingTime,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                      color: Colors.grey),
                ],
              ),
              if (_expanded) ...[
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 8),
                Text(m.description,
                    style:
                        TextStyle(color: Colors.grey[700], height: 1.5)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(m.leader,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
