import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class VisitScreen extends StatelessWidget {
  const VisitScreen({super.key});

  Future<void> _openMap() async {
    // Dolla Hill, Ndola, Zambia approximate coordinates
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=Dolla+Hill+Ndola+Zambia',
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _callPhone() async {
    final uri = Uri.parse('tel:+260XXXXXXXXX');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _sendEmail() async {
    final uri = Uri.parse('mailto:church@calvary.zm?subject=Visitor Inquiry');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visit Us')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Map placeholder
            GestureDetector(
              onTap: _openMap,
              child: Container(
                height: 200,
                width: double.infinity,
                color: const Color(0xFFDDE8F5),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Grid lines to mimic a map
                    CustomPaint(painter: _MapGridPainter()),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.location_pin, color: Color(0xFFC62828), size: 48),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                          ),
                          child: const Text(
                            'Tap to open in Maps',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location details
                  const Text(
                    'Calvary Chapel Ndola',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF003366),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Reaching the Lost, Equipping the Saints',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 20),

                  _InfoRow(
                    icon: Icons.location_on,
                    title: 'Address',
                    value: 'Dolla Hill, Ndola, Zambia',
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.access_time,
                    title: 'Sunday Service',
                    value: '9:00 AM',
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.access_time,
                    title: 'Wednesday Prayer',
                    value: '6:00 PM',
                  ),
                  const Divider(height: 24),
                  _InfoRow(
                    icon: Icons.email,
                    title: 'Email',
                    value: 'church@calvary.zm',
                  ),
                  const SizedBox(height: 28),

                  // Action buttons
                  const Text(
                    'Get Here',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF003366),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.map,
                          label: 'Open Maps',
                          color: const Color(0xFF003366),
                          onTap: _openMap,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.phone,
                          label: 'Call Us',
                          color: const Color(0xFF2E7D32),
                          onTap: _callPhone,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionButton(
                          icon: Icons.email,
                          label: 'Email',
                          color: const Color(0xFFE65100),
                          onTap: _sendEmail,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // What to expect
                  const Text(
                    'What to Expect',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF003366),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    'Warm and friendly welcome from our team',
                    'Contemporary worship music',
                    'Expository Bible teaching — book by book, verse by verse',
                    'Children\'s ministry available during the service',
                    'Fellowship and refreshments after service',
                  ].map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 18),
                        const SizedBox(width: 10),
                        Expanded(child: Text(item, style: const TextStyle(fontSize: 14))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  const _InfoRow({required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF003366), size: 22),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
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
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFBFD4E8)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Draw some fake "roads"
    final roadPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4;
    canvas.drawLine(Offset(0, size.height * 0.4), Offset(size.width, size.height * 0.4), roadPaint);
    canvas.drawLine(Offset(size.width * 0.5, 0), Offset(size.width * 0.5, size.height), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.7), Offset(size.width * 0.5, size.height * 0.7), roadPaint);
  }

  @override
  bool shouldRepaint(_) => false;
}
