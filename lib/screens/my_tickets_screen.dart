import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/orders_provider.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  late Future<void> _fetchFuture;

  @override
  void initState() {
    super.initState();
    _fetchFuture = Provider.of<OrdersProvider>(context, listen: false).fetchOrders();
  }

  Future<void> _refreshOrders() async {
    setState(() {
      _fetchFuture = Provider.of<OrdersProvider>(context, listen: false).fetchOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Tickets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: theme.colorScheme.onSurface,
      ),
      body: FutureBuilder<void>(
        future: _fetchFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return Consumer<OrdersProvider>(
            builder: (context, ordersProvider, child) {
              final orders = ordersProvider.orders;

              if (orders.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _refreshOrders,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: 150),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.confirmation_num_outlined,
                              size: 80,
                              color: theme.colorScheme.primary.withOpacity(0.4),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'You have no tickets yet.',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Explore events and purchase some tickets!',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _refreshOrders,
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    final eventDate = DateFormat('EEEE, MMMM d, yyyy').format(order.event.dateTime);
                    final eventTime = DateFormat('h:mm a').format(order.event.dateTime);

                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipPath(
                        clipper: TicketClipper(punchRadius: 10, punchPositionRatio: 0.62),
                        child: Container(
                          color: theme.colorScheme.surface,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 1. Header Image & Category
                              Stack(
                                children: [
                                  SizedBox(
                                    height: 140,
                                    width: double.infinity,
                                    child: Image.network(
                                      order.event.imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) => Container(
                                        color: theme.colorScheme.primaryContainer,
                                        child: Center(
                                          child: Icon(
                                            Icons.event,
                                            color: theme.colorScheme.onPrimaryContainer,
                                            size: 48,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withOpacity(0.7),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 12,
                                    left: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.secondaryContainer,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        order.event.category.toUpperCase(),
                                        style: TextStyle(
                                          color: theme.colorScheme.onSecondaryContainer,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 12,
                                    left: 16,
                                    right: 16,
                                    child: Text(
                                      order.event.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              // 2. Ticket Details
                              Padding(
                                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                                child: Column(
                                  children: [
                                    _buildDetailRow(
                                      context,
                                      Icons.calendar_today_outlined,
                                      'Date & Time',
                                      '$eventDate at $eventTime',
                                    ),
                                    const SizedBox(height: 12),
                                    _buildDetailRow(
                                      context,
                                      Icons.location_on_outlined,
                                      'Location',
                                      order.event.location,
                                    ),
                                  ],
                                ),
                              ),
                              // 3. Dashed line punch-out connector
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 18),
                                child: CustomPaint(
                                  size: const Size(double.infinity, 1),
                                  painter: DashedLinePainter(
                                    color: theme.colorScheme.outlineVariant,
                                    dashWidth: 6,
                                    dashSpace: 4,
                                  ),
                                ),
                              ),
                              // 4. Ticket Stub / Barcode part
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        _buildStubInfo(context, 'QTY', '${order.quantity} x'),
                                        _buildStubInfo(context, 'PRICE', 'KSh ${(order.totalPrice / order.quantity).toStringAsFixed(2)}'),
                                        _buildStubInfo(
                                          context,
                                          'TOTAL',
                                          'KSh ${order.totalPrice.toStringAsFixed(2)}',
                                          isBold: true,
                                          textColor: theme.colorScheme.primary,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    // Mock Barcode
                                    Container(
                                      height: 50,
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: List.generate(
                                          30,
                                          (i) => Container(
                                            width: (i % 3 == 0) ? 3.0 : ((i % 5 == 0) ? 1.0 : 2.0),
                                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'ORDER ID: ${order.id.toUpperCase()}',
                                      style: TextStyle(
                                        fontSize: 10,
                                        letterSpacing: 1.5,
                                        color: theme.colorScheme.onSurfaceVariant,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStubInfo(BuildContext context, String label, String value, {bool isBold = false, Color? textColor}) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: textColor ?? theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

class TicketClipper extends CustomClipper<Path> {
  final double punchRadius;
  final double punchPositionRatio;

  TicketClipper({required this.punchRadius, required this.punchPositionRatio});

  @override
  Path getClip(Size size) {
    final path = Path();
    final punchY = size.height * punchPositionRatio;

    // Start top-left
    path.moveTo(0.0, 0.0);
    // Line to start of left punch
    path.lineTo(0.0, punchY - punchRadius);
    // Left punch (arc inwards)
    path.arcToPoint(
      Offset(0.0, punchY + punchRadius),
      radius: Radius.circular(punchRadius),
      clockwise: false,
    );
    // Line to bottom-left
    path.lineTo(0.0, size.height);
    // Line to bottom-right
    path.lineTo(size.width, size.height);
    // Line to start of right punch
    path.lineTo(size.width, punchY + punchRadius);
    // Right punch (arc inwards)
    path.arcToPoint(
      Offset(size.width, punchY - punchRadius),
      radius: Radius.circular(punchRadius),
      clockwise: false,
    );
    // Line to top-right
    path.lineTo(size.width, 0.0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class DashedLinePainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashSpace;
  final double strokeWidth;

  DashedLinePainter({
    required this.color,
    this.dashWidth = 5,
    this.dashSpace = 3,
    this.strokeWidth = 1,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
