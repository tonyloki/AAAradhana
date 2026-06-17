import 'package:flutter/material.dart';
import '../../services/prasadam_service.dart';
import '../../models/prasadam_order_model.dart';

class TrackingScreen extends StatefulWidget {
  final String orderId;

  const TrackingScreen({super.key, required this.orderId});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final _prasadamService = PrasadamService();
  late Future<PrasadamOrderModel> _orderFuture;

  static const Color primaryBrown = Color(0xFF8D3B03);
  static const Color accentPeach = Color(0xFFFFF3EC);
  static const Color bgCream = Color(0xFFFAF6F2);
  static const Color textDark = Color(0xFF2A1C15);

  @override
  void initState() {
    super.initState();
    _refreshOrder();
  }

  void _refreshOrder() {
    setState(() {
      _orderFuture = _prasadamService.fetchOrderDetails(widget.orderId);
    });
  }

  void _simulateStatusUpdate(String status) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator(color: primaryBrown)),
    );

    try {
      await _prasadamService.updateOrderStatus(widget.orderId, status);
      if (mounted) {
        Navigator.of(context).pop(); // Dismiss loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Simulated Status: $status'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 1),
          ),
        );
        _refreshOrder();
      }
    } catch (e) {
      if (mounted) {
        Navigator.of(context).pop(); // Dismiss loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed: ${e.toString()}'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgCream,
      appBar: AppBar(
        title: const Text('Prasadam Tracking', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: bgCream,
        elevation: 0,
        foregroundColor: textDark,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshOrder,
          ),
        ],
      ),
      body: FutureBuilder<PrasadamOrderModel>(
        future: _orderFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: primaryBrown));
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error.toString()}'),
            );
          }

          final order = snapshot.data!;
          final currentStatus = order.status.toUpperCase();

          // Define statuses and active indexes
          final List<String> statuses = ['PENDING', 'PACKED', 'DISPATCHED', 'IN TRANSIT', 'DELIVERED'];
          int activeIndex = statuses.indexOf(currentStatus);
          if (activeIndex == -1) activeIndex = 0; // fallback

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Shiprocket Info Header Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: accentPeach),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('CARRIER', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                                    SizedBox(height: 4),
                                    Text('Shiprocket Aggregator', style: TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: primaryBrown.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'Standard Shipping',
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primaryBrown),
                                  ),
                                ),
                              ],
                            ),
                            const Divider(height: 24, color: bgCream),
                            _buildMetaRow('Tracking Number', order.trackingNumber),
                            const SizedBox(height: 8),
                            _buildMetaRow('Shiprocket Order ID', order.shiprocketOrderId),
                            const SizedBox(height: 8),
                            _buildMetaRow('Estimated Delivery', '2-3 Business Days'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      const Text(
                        'DELIVERY TIMELINE',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.0),
                      ),
                      const SizedBox(height: 16),

                      // Delivery Timeline List
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: accentPeach),
                        ),
                        child: Column(
                          children: List.generate(statuses.length, (index) {
                            final statusName = statuses[index];
                            final isCompleted = index <= activeIndex;
                            final isCurrent = index == activeIndex;

                            return IntrinsicHeight(
                              child: Row(
                                children: [
                                  // Timeline line and bullet
                                  Column(
                                    children: [
                                      Container(
                                        width: 14,
                                        height: 14,
                                        decoration: BoxDecoration(
                                          color: isCompleted ? primaryBrown : Colors.grey.withOpacity(0.3),
                                          shape: BoxShape.circle,
                                          border: isCurrent
                                              ? Border.all(color: accentPeach, width: 3)
                                              : null,
                                        ),
                                        child: isCompleted && !isCurrent
                                            ? const Icon(Icons.check, size: 9, color: Colors.white)
                                            : null,
                                      ),
                                      if (index < statuses.length - 1)
                                        Expanded(
                                          child: Container(
                                            width: 2,
                                            color: index < activeIndex
                                                ? primaryBrown
                                                : Colors.grey.withOpacity(0.2),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 16),
                                  // Status details
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(bottom: 24.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _formatStatus(statusName),
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: isCurrent ? FontWeight.bold : FontWeight.w600,
                                              color: isCompleted ? textDark : Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            _getStatusDescription(statusName),
                                            style: const TextStyle(fontSize: 11, color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Delivery Address
                      const Text(
                        'SHIPPING ADDRESS',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.0),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: accentPeach),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(order.shippingName, style: const TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                            const SizedBox(height: 4),
                            Text(order.shippingAddressLine1, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                            if (order.shippingAddressLine2.isNotEmpty)
                              Text(order.shippingAddressLine2, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                            Text('${order.shippingCity}, ${order.shippingState} - ${order.shippingPincode}', style: const TextStyle(fontSize: 13, color: Colors.grey)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
                                const SizedBox(width: 6),
                                Text(order.shippingPhone, style: const TextStyle(fontSize: 13, color: textDark, fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Simulation Bar for Internship Review
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: accentPeach, width: 2)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'INTERNSHIP DEMO: SIMULATE STATUS UPDATE',
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: primaryBrown, letterSpacing: 0.5),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSimulationButton('Packed', 'PACKED', currentStatus),
                        _buildSimulationButton('Dispatch', 'DISPATCHED', currentStatus),
                        _buildSimulationButton('Transit', 'IN TRANSIT', currentStatus),
                        _buildSimulationButton('Deliver', 'DELIVERED', currentStatus),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSimulationButton(String label, String status, String currentStatus) {
    final isActive = currentStatus == status;
    return SizedBox(
      height: 32,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? primaryBrown : bgCream,
          foregroundColor: isActive ? Colors.white : textDark,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onPressed: () => _simulateStatusUpdate(status),
        child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildMetaRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textDark)),
      ],
    );
  }

  String _formatStatus(String status) {
    switch (status) {
      case 'PENDING':
        return 'Order Confirmed';
      case 'PACKED':
        return 'Prasadam Packed';
      case 'DISPATCHED':
        return 'Dispatched';
      case 'IN TRANSIT':
        return 'In Transit';
      case 'DELIVERED':
        return 'Delivered';
      default:
        return status;
    }
  }

  String _getStatusDescription(String status) {
    switch (status) {
      case 'PENDING':
        return 'The temple has packed the holy prasadam items.';
      case 'PACKED':
        return 'Shiprocket agent has picked up the box.';
      case 'DISPATCHED':
        return 'In transit from Madurai Hub to sorting center.';
      case 'IN TRANSIT':
        return 'Out for delivery in your city.';
      case 'DELIVERED':
        return 'Prasadam delivered to your doorstep. Stay blessed!';
      default:
        return 'Processing...';
    }
  }
}
