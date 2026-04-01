import 'package:flutter/material.dart';
import 'visit_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero SliverAppBar
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Calvary Chapel Ndola',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF003366), Color(0xFF0077CC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.church, color: Colors.white, size: 48),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Teaching the Word',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const Text(
                      'Book by book · Verse by verse',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome banner
                  Card(
                    color: const Color(0xFFEEF4FF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.waving_hand, color: Color(0xFF003366), size: 32),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Welcome!',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF003366),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Join us Sundays at 9:00 AM in Dolla Hill, Ndola.',
                                  style: TextStyle(color: Colors.grey[700], fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick actions grid
                  const Text(
                    'Quick Access',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Color(0xFF003366),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      _QuickCard(
                        icon: Icons.headphones,
                        label: 'Sermons',
                        color: const Color(0xFF0055AA),
                        onTap: () => Navigator.pushNamed(context, '/sermons'),
                      ),
                      _QuickCard(
                        icon: Icons.menu_book,
                        label: 'Bible Reading',
                        color: const Color(0xFF2E7D32),
                        onTap: () => Navigator.pushNamed(context, '/bible'),
                      ),
                      _QuickCard(
                        icon: Icons.event,
                        label: 'Events',
                        color: const Color(0xFF6A1B9A),
                        onTap: () => Navigator.pushNamed(context, '/events'),
                      ),
                      _QuickCard(
                        icon: Icons.people,
                        label: 'Ministries',
                        color: const Color(0xFFC62828),
                        onTap: () => Navigator.pushNamed(context, '/ministries'),
                      ),
                      _QuickCard(
                        icon: Icons.location_on,
                        label: 'Visit Us',
                        color: const Color(0xFF00695C),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VisitScreen())),
                      ),
                      _QuickCard(
                        icon: Icons.mail,
                        label: 'Contact',
                        color: const Color(0xFFE65100),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactScreen())),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Scripture of the week
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF003366), Color(0xFF005599)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Row(
                          children: [
                            Icon(Icons.format_quote, color: Colors.white70, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Scripture of the Week',
                              style: TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          '"For the word of God is alive and active. Sharper than any double-edged sword..."',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '— Hebrews 4:12',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Footer
                  Center(
                    child: Text(
                      '© 2025 Calvary Chapel Ndola\nReaching the Lost, Equipping the Saints.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
