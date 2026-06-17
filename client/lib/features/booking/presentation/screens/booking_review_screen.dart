import 'package:flutter/material.dart';
import '../../services/booking_service.dart';
import '../../models/temple_model.dart';
import 'booking_success_screen.dart';

class BookingReviewScreen extends StatefulWidget {
  const BookingReviewScreen({super.key});

  @override
  State<BookingReviewScreen> createState() => _BookingReviewScreenState();
}

class _BookingReviewScreenState extends State<BookingReviewScreen> {
  final _bookingService = BookingService();

  // Devotee details controllers
  final _userNameController = TextEditingController();
  final _userAddressController = TextEditingController();
  final _nameController = TextEditingController();
  final _gothramController = TextEditingController();
  String _selectedNakshatra = 'Rohini';
  String _selectedRelationship = 'Self';
  final List<String> _relationships = ['Self', 'Father', 'Mother', 'Spouse', 'Son', 'Daughter', 'Other'];

  List<TempleModel> _temples = [];
  TempleModel? _selectedTemple;
  bool _isLoadingTemples = true;

  // Shipping details controllers (only shown if prasadam is toggled)
  bool _addPrasadam = false;
  final _shipNameController = TextEditingController();
  final _shipPhoneController = TextEditingController();
  final _shipAddress1Controller = TextEditingController();
  final _shipAddress2Controller = TextEditingController();
  final _shipCityController = TextEditingController();
  final _shipStateController = TextEditingController();
  final _shipPincodeController = TextEditingController();

  bool _isLoading = false;

  final List<String> _nakshatras = [
    'Ashwini', 'Bharani', 'Krittika', 'Rohini', 'Mrigashira', 'Ardra',
    'Punarvasu', 'Pushya', 'Ashlesha', 'Magha', 'Purva Phalguni', 'Uttara Phalguni',
    'Hasta', 'Chitra', 'Svati', 'Vishakha', 'Anuradha', 'Jyeshtha',
    'Mula', 'Purva Ashadha', 'Uttara Ashadha', 'Shravana', 'Dhanishta', 'Shatabhisha',
    'Purva Bhadrapada', 'Uttara Bhadrapada', 'Revati'
  ];

  // Colors based on mock UI image
  static const Color primaryBrown = Color(0xFF8D3B03);
  static const Color accentPeach = Color(0xFFFFF3EC);
  static const Color bgCream = Color(0xFFFAF6F2);
  static const Color textDark = Color(0xFF2A1C15);

  @override
  void initState() {
    super.initState();
    _loadTemples();
  }

  Future<void> _loadTemples() async {
    try {
      final temples = await _bookingService.fetchTemples();
      if (mounted) {
        setState(() {
          _temples = temples;
          if (temples.isNotEmpty) {
            _selectedTemple = temples.first;
          }
          _isLoadingTemples = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingTemples = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to load temples')),
        );
      }
    }
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _userAddressController.dispose();
    _nameController.dispose();
    _gothramController.dispose();
    _shipNameController.dispose();
    _shipPhoneController.dispose();
    _shipAddress1Controller.dispose();
    _shipAddress2Controller.dispose();
    _shipCityController.dispose();
    _shipStateController.dispose();
    _shipPincodeController.dispose();
    super.dispose();
  }

  void _handlePayment() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final booking = await _bookingService.createBooking(
        userName: _userNameController.text.trim(),
        userAddress: _userAddressController.text.trim(),
        templeId: _selectedTemple!.id,
        templeName: _selectedTemple!.name,
        deityName: _selectedTemple!.deityName,
        bookingDate: '2024-10-24',
        bookingTime: '06:30 AM',
        devoteeName: _nameController.text.trim(),
        devoteeRelationship: _selectedRelationship,
        devoteeNakshatra: _selectedNakshatra,
        devoteeGothram: _gothramController.text.trim(),
        hasPrasadamDelivery: _addPrasadam,
        shippingName: _addPrasadam ? _shipNameController.text.trim() : null,
        shippingPhone: _addPrasadam ? _shipPhoneController.text.trim() : null,
        shippingAddressLine1: _addPrasadam ? _shipAddress1Controller.text.trim() : null,
        shippingAddressLine2: _addPrasadam ? _shipAddress2Controller.text.trim() : null,
        shippingCity: _addPrasadam ? _shipCityController.text.trim() : null,
        shippingState: _addPrasadam ? _shipStateController.text.trim() : null,
        shippingPincode: _addPrasadam ? _shipPincodeController.text.trim() : null,
      );

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => BookingSuccessScreen(booking: booking),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoadingTemples) {
      return const Scaffold(backgroundColor: bgCream, body: Center(child: CircularProgressIndicator(color: primaryBrown)));
    }
    if (_selectedTemple == null) {
      return const Scaffold(backgroundColor: bgCream, body: Center(child: Text('No temples available')));
    }

    double abhishekamFee = _selectedTemple!.defaultAbhishekamFee;
    double platformFee = _selectedTemple!.defaultPlatformFee;
    double gst = _selectedTemple!.defaultGst;
    double prasadamFee = _selectedTemple!.defaultPrasadamFee;
    double total = abhishekamFee + platformFee + gst + (_addPrasadam ? prasadamFee : 0.0);

    return Scaffold(
      backgroundColor: bgCream,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header Banner
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      color: accentPeach,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    left: 15,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: primaryBrown),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  Positioned(
                    top: 15,
                    right: 15,
                    child: IconButton(
                      icon: const Icon(Icons.notifications_outlined, color: primaryBrown),
                      onPressed: () {},
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 30,
                            width: 30,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: primaryBrown,
                            ),
                            child: const Icon(Icons.temple_hindu, size: 18, color: Colors.white),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Aaradhana',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        decoration: BoxDecoration(
                          color: primaryBrown,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Text(
                          'Booking Review',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Abhishekam Summary Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: accentPeach),
                        boxShadow: [
                          BoxShadow(
                            color: primaryBrown.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Abhishekam Summary',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: primaryBrown,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('TEMPLE', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text(
                                    _selectedTemple!.name,
                                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textDark),
                                  ),
                                ],
                              ),
                              const Icon(Icons.stars, color: accentPeach, size: 24),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text('DEITY', style: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text(
                                    _selectedTemple!.deityName,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: textDark),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Divider(height: 24, color: bgCream),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.calendar_today_outlined, size: 16, color: primaryBrown),
                                  SizedBox(width: 6),
                                  Text('Oct 24, 2024', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: textDark)),
                                ],
                              ),
                              Row(
                                children: [
                                  Icon(Icons.access_time, size: 16, color: primaryBrown),
                                  SizedBox(width: 6),
                                  Text('06:30 AM', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: textDark)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // User Details Form
                    const Text(
                      'USER / BILLING DETAILS',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentPeach.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accentPeach),
                      ),
                      child: TextField(
                        controller: _userNameController,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                        decoration: const InputDecoration(
                          labelText: 'YOUR NAME',
                          labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentPeach.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accentPeach),
                      ),
                      child: TextField(
                        controller: _userAddressController,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                        decoration: const InputDecoration(
                          labelText: 'YOUR ADDRESS',
                          labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Devotee Details Form
                    const Text(
                      'DEVOTEE DETAILS',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentPeach.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: accentPeach),
                            ),
                            child: TextField(
                              controller: _nameController,
                              style: const TextStyle(fontWeight: FontWeight.w500),
                              decoration: const InputDecoration(
                                labelText: 'NAME',
                                labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 1,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentPeach.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: accentPeach),
                            ),
                            child: DropdownButtonFormField<String>(
                              value: _selectedRelationship,
                              style: const TextStyle(fontWeight: FontWeight.w500, color: textDark, fontSize: 13),
                              decoration: const InputDecoration(
                                labelText: 'RELATION',
                                labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                                border: InputBorder.none,
                              ),
                              items: _relationships.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                setState(() {
                                  _selectedRelationship = newValue!;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentPeach.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: accentPeach),
                            ),
                            child: DropdownButtonFormField<String>(
                              value: _selectedNakshatra,
                              style: const TextStyle(fontWeight: FontWeight.w500, color: textDark),
                              decoration: const InputDecoration(
                                labelText: 'NAKSHATRA',
                                labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                                border: InputBorder.none,
                              ),
                              items: _nakshatras.map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                setState(() {
                                  _selectedNakshatra = newValue!;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentPeach.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: accentPeach),
                            ),
                            child: TextField(
                              controller: _gothramController,
                              style: const TextStyle(fontWeight: FontWeight.w500),
                              decoration: const InputDecoration(
                                labelText: 'GOTHRAM',
                                labelStyle: TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Add Prasadam Toggle
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accentPeach),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: accentPeach,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.card_giftcard, color: primaryBrown, size: 20),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Add prasadam delivery',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: textDark),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  '₹120 ADDITIONAL',
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: primaryBrown),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: _addPrasadam,
                            activeColor: primaryBrown,
                            activeTrackColor: accentPeach,
                            onChanged: (val) {
                              setState(() {
                                _addPrasadam = val;
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    // Inline Shipping Form (Expands elegantly)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: _addPrasadam ? 390 : 0,
                      curve: Curves.easeInOut,
                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 16),
                            const Text(
                              'PRASADAM DELIVERY ADDRESS',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: accentPeach),
                              ),
                              child: TextField(
                                controller: _shipNameController,
                                decoration: const InputDecoration(
                                  labelText: 'RECIPIENT NAME',
                                  labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: accentPeach),
                              ),
                              child: TextField(
                                controller: _shipPhoneController,
                                keyboardType: TextInputType.phone,
                                decoration: const InputDecoration(
                                  labelText: 'PHONE NUMBER',
                                  labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: accentPeach),
                              ),
                              child: TextField(
                                controller: _shipAddress1Controller,
                                decoration: const InputDecoration(
                                  labelText: 'ADDRESS LINE 1',
                                  labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: accentPeach),
                              ),
                              child: TextField(
                                controller: _shipAddress2Controller,
                                decoration: const InputDecoration(
                                  labelText: 'ADDRESS LINE 2 (OPTIONAL)',
                                  labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: accentPeach),
                                    ),
                                    child: TextField(
                                      controller: _shipCityController,
                                      decoration: const InputDecoration(
                                        labelText: 'CITY',
                                        labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: accentPeach),
                                    ),
                                    child: TextField(
                                      controller: _shipStateController,
                                      decoration: const InputDecoration(
                                        labelText: 'STATE',
                                        labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: accentPeach),
                                    ),
                                    child: TextField(
                                      controller: _shipPincodeController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        labelText: 'PINCODE',
                                        labelStyle: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.grey),
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Price Breakdown
                    const Text(
                      'PRICE BREAKDOWN',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: accentPeach),
                      ),
                      child: Column(
                        children: [
                          _buildPriceRow('Abhishekam Fee', '₹${abhishekamFee.toStringAsFixed(0)}'),
                          const SizedBox(height: 8),
                          _buildPriceRow('Platform Fee', '₹${platformFee.toStringAsFixed(0)}'),
                          const SizedBox(height: 8),
                          _buildPriceRow('GST (18%)', '₹${gst.toStringAsFixed(0)}'),
                          if (_addPrasadam) ...[
                            const SizedBox(height: 8),
                            _buildPriceRow('Prasadam Delivery', '₹${prasadamFee.toStringAsFixed(0)}'),
                          ],
                          const Divider(height: 24, color: bgCream),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total Amount',
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textDark),
                              ),
                              Text(
                                '₹${total.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: primaryBrown,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Pay CTA Button
                    SizedBox(
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBrown,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _isLoading ? null : _handlePayment,
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.white)
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Pay ₹${total.toStringAsFixed(0)}',
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, size: 18),
                                ],
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'By clicking pay, you agree to our spiritual service terms and temple conduct guidelines.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: textDark)),
      ],
    );
  }
}
