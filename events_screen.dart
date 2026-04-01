import 'package:flutter/material.dart';

class ChurchEvent {
  final String title;
  final String date;
  final String time;
  final String location;
  final String description;
  final IconData icon;
  final Color color;

  const ChurchEvent({
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.description,
    required this.icon,
    required this.color,
  });
}

const _events = [
  ChurchEvent(
    title: 'Sunday Morning Service',
    date: 'Every Sunday',
    time: '9:00 AM',
    location: 'Dolla Hill, Ndola',
    description: 'Join us for worship, prayer, and the teaching of God\'s Word.',
    icon: Icons.church,
    color: Color(0xFF003366),
  ),
  ChurchEvent(
    title: 'Wednesday Prayer Meeting',
    date: 'Every Wednesday',
    time: '6:00 PM',
    location: 'Dolla Hill, Ndola',
    description: 'Come together mid-week for corporate prayer and fellowship.',
    icon: Icons.groups,
    color: Color(0xFF6A1B9A),
  ),
  ChurchEvent(
    title: 'Youth & Teens Meeting',
    date: 'Every Friday',
    time: '5:30 PM',
    location: 'Youth Hall, Ndola',
    description: 'A vibrant gathering for young people to grow in faith.',
    icon: Icons.people_alt,
    color: Color(0xFFC62828),
  ),
  ChurchEvent(
    title: 'Women\'s Fellowship',
    date: '1st Saturday of the Month',
    time: '10:00 AM',
    location: 'Dolla Hill, Ndola',
    description: 'Women coming together to study the Word and encourage each other.',
    icon: Icons.favorite,
    color: Color(0xFFAD1457),
  ),
  ChurchEvent(
    title: 'Men\'s Discipleship',
    date: '2nd Saturday of the Month',
    time: '7:00 AM',
    location: 'Dolla Hill, Ndola',
    description: 'Men\'s early morning Bible study and discipleship.',
    icon: Icons.person,
    color: Color(0xFF00695C),
  ),
  ChurchEvent(
    title: 'Outreach & Missions',
    date: 'Last Saturday of the Month',
    time: '8:00 AM',
    location: 'Various locations, Ndola',
    description: 'Reaching out to the community with the love of Christ.',
    icon: Icons.volunteer_activism,
    color: Color(0xFFE65100),
  ),
];

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Events & Announcements')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Announcement banner
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFFCA28).withOpacity(0.6)),
            ),
            child: const Row(
              children: [
                Icon(Icons.campaign, color: Color(0xFFF9A825), size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Church Announcement',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFF9A825))),
                      SizedBox(height: 4),
                      Text(
                        'Special Baptism Service coming soon — speak to a pastor for more info.',
                        style: TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Text(
            'Regular Meetings',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Color(0xFF003366),
            ),
          ),
          const SizedBox(height: 12),

          ..._events.map((event) => _EventCard(event: event)),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final ChurchEvent event;
  const _EventCard({required this.event});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: event.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(event.icon, color: event.color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(event.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      const SizedBox(width: 12),
                      const Icon(Icons.access_time, size: 12, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(event.time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 12, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(event.location,
                            style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    event.description,
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
