import 'package:flutter/material.dart';

void main() {
  runApp(const LinQApp());
}

const primaryColor = Color(0xFF246BFD);
const darkColor = Color(0xFF172B4D);
const backgroundColor = Color(0xFFF6F8FC);
const successColor = Color(0xFF16834B);

class LinQApp extends StatelessWidget {
  const LinQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LinQ SmartMatch',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: darkColor,
          elevation: 0,
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// --------------------------------------------------
// DATA MODELS & SERVICES
// --------------------------------------------------

class VehicleOption {
  final String id;
  final String category;
  final String manufacturer;
  final String modelName;
  final double baseFare;
  final double pricePerKm;

  const VehicleOption({
    required this.id,
    required this.category,
    required this.manufacturer,
    required this.modelName,
    required this.baseFare,
    required this.pricePerKm,
  });

  String get fullName => '$manufacturer $modelName';
}

class PricingService {
  static final List<VehicleOption> availableVehicles = [
    const VehicleOption(id: 'v1', category: 'Hatchback', manufacturer: 'Maruti', modelName: 'Swift', baseFare: 20.0, pricePerKm: 12.0),
    const VehicleOption(id: 'v2', category: 'Hatchback', manufacturer: 'Hyundai', modelName: 'Grand i10', baseFare: 20.0, pricePerKm: 12.0),
    const VehicleOption(id: 'v3', category: 'Sedan', manufacturer: 'Honda', modelName: 'City', baseFare: 30.0, pricePerKm: 15.0),
    const VehicleOption(id: 'v4', category: 'Sedan', manufacturer: 'Maruti', modelName: 'Dzire', baseFare: 25.0, pricePerKm: 14.0),
    const VehicleOption(id: 'v5', category: 'SUV', manufacturer: 'Hyundai', modelName: 'Creta', baseFare: 40.0, pricePerKm: 18.0),
    const VehicleOption(id: 'v6', category: 'Premium SUV', manufacturer: 'Toyota', modelName: 'Innova Crysta', baseFare: 60.0, pricePerKm: 25.0),
    const VehicleOption(id: 'v7', category: 'Bike', manufacturer: 'Honda', modelName: 'Activa', baseFare: 10.0, pricePerKm: 7.0),
    const VehicleOption(id: 'v8', category: 'Bike', manufacturer: 'Royal Enfield', modelName: 'Classic 350', baseFare: 15.0, pricePerKm: 9.0),
  ];

  static Map<String, dynamic> calculatePrice({
    required VehicleOption vehicle,
    required double distanceKm,
    required double detourKm,
    required int passengerCount,
    double additionalFees = 10.0,
  }) {
    final baseFare = vehicle.baseFare;
    final distanceCharge = distanceKm * vehicle.pricePerKm;
    final detourCharge = detourKm * vehicle.pricePerKm;
    final totalEstimatedPrice = baseFare + distanceCharge + detourCharge + additionalFees;
    final count = passengerCount > 0 ? passengerCount : 1;
    final pricePerPassenger = totalEstimatedPrice / count;

    return {
      'vehicleId': vehicle.id,
      'vehicleName': vehicle.fullName,
      'vehicleCategory': vehicle.category,
      'baseFare': baseFare,
      'pricePerKm': vehicle.pricePerKm,
      'distanceKm': distanceKm,
      'detourKm': detourKm,
      'distanceCharge': distanceCharge,
      'detourCharge': detourCharge,
      'additionalFees': additionalFees,
      'totalEstimatedPrice': totalEstimatedPrice,
      'passengerCount': count,
      'pricePerPassenger': pricePerPassenger,
    };
  }
}

// Global state for demonstration history & profile
class AppState {
  static String userName = 'Abhivardhan Rao';
  static String userEmail = 'rao.abhivardhan@gmail.com';
  static String userPhone = '+91 98765 43210';
  static int completedRides = 24;
  static int cancelledRides = 1;
  static int reliabilityScore = 98;

  static final List<Map<String, dynamic>> rideHistory = [
    {
      'id': 'RIDE_882',
      'route': 'Ameerpet ➔ Gachibowli',
      'partner': 'Rahul Sharma',
      'date': 'Yesterday, 08:30 AM',
      'status': 'Completed',
      'price': '₹140',
    },
    {
      'id': 'RIDE_841',
      'route': 'SR Nagar ➔ HITEC City',
      'partner': 'Priya Reddy',
      'date': '15 Dec 2026, 09:00 AM',
      'status': 'Completed',
      'price': '₹95',
    },
  ];

  static final List<Map<String, dynamic>> notifications = [
    {'title': 'Ride Confirmed!', 'body': 'Your ride with Rahul Sharma is confirmed for tomorrow at 08:30 AM.', 'time': '2h ago'},
    {'title': 'Reliability Bonus', 'body': 'Your reliability score increased to 98% due to consistent on-time commutes.', 'time': '1d ago'},
  ];
}

// --------------------------------------------------
// MAIN NAVIGATION SHELL
// --------------------------------------------------

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  final screens = [
    const HomeScreen(),
    const MyRidesScreen(),
    const NotificationsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) => setState(() => currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: primaryColor),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car, color: primaryColor),
            label: 'My Rides',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications, color: primaryColor),
            label: 'Notifications',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: primaryColor),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// HOME SCREEN
// --------------------------------------------------

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void openRequest(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RideRequestScreen(title: title),
      ),
    );
  }

  Widget actionCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    Color color,
  ) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => openRequest(context, title),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withValues(alpha: 0.12),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.route, color: primaryColor, size: 30),
            SizedBox(width: 8),
            Text(
              'LinQ SmartMatch',
              style: TextStyle(
                color: darkColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Travel smarter.\nTravel together.',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: darkColor,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Find reliable travel partners and estimate vehicle fares per kilometer instantly.',
              style: TextStyle(color: Colors.blueGrey, height: 1.5),
            ),
            const SizedBox(height: 25),
            actionCard(
              context,
              Icons.search,
              'Find a Ride',
              'Discover best matching commuters & vehicle pricing.',
              primaryColor,
            ),
            const SizedBox(height: 16),
            actionCard(
              context,
              Icons.directions_car,
              'Offer a Ride',
              'Share your journey and connect with passengers.',
              successColor,
            ),
            const SizedBox(height: 25),
            const Text(
              'Active & Upcoming Rides',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: darkColor,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFFEAF1FF),
                    child: Icon(Icons.directions_car, color: primaryColor),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ameerpet ➔ Gachibowli',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text('Tomorrow, 08:30 AM • Maruti Swift', style: TextStyle(color: Colors.blueGrey, fontSize: 13)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7F7EF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Confirmed', style: TextStyle(color: successColor, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF1FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, color: primaryColor, size: 30),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Intelligent Matching & Pricing Engine',
                          style: TextStyle(fontWeight: FontWeight.bold, color: darkColor),
                        ),
                        SizedBox(height: 7),
                        Text(
                          'Our Serverpod backend evaluates routes, time windows, detour limits, reliability, and vehicle rates (per km) in real-time.',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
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

// --------------------------------------------------
// RIDE REQUEST SCREEN
// --------------------------------------------------

class RideRequestScreen extends StatefulWidget {
  final String title;

  const RideRequestScreen({super.key, required this.title});

  @override
  State<RideRequestScreen> createState() => _RideRequestScreenState();
}

class _RideRequestScreenState extends State<RideRequestScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController(text: 'Abhivardhan Rao');
  final pickupController = TextEditingController(text: 'Ameerpet');
  final destinationController = TextEditingController(text: 'Gachibowli');
  final detourController = TextEditingController(text: '5');
  final distanceController = TextEditingController(text: '15.0');

  String role = 'Passenger';
  String flexibility = '15 minutes';
  String rideType = 'Car';
  DateTime? departureDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay? departureTime = const TimeOfDay(hour: 8, minute: 30);
  bool recurring = false;

  @override
  void dispose() {
    nameController.dispose();
    pickupController.dispose();
    destinationController.dispose();
    detourController.dispose();
    distanceController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: departureDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date != null) setState(() => departureDate = date);
  }

  Future<void> selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: departureTime ?? TimeOfDay.now(),
    );
    if (time != null) setState(() => departureTime = time);
  }

  Widget inputField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget dropdownField(
    String label,
    String value,
    List<String> items,
    ValueChanged<String?> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  void submitRequest() {
    if (!formKey.currentState!.validate()) return;

    if (departureDate == null || departureTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select departure date and time')),
      );
      return;
    }

    final distance = double.tryParse(distanceController.text) ?? 15.0;
    final detour = double.tryParse(detourController.text) ?? 5.0;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VehicleSelectionScreen(
          distanceKm: distance,
          detourKm: detour,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Ride Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Plan Your Journey',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: darkColor,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter travel details to compute route compatibility & fair vehicle pricing.',
                style: TextStyle(color: Colors.blueGrey),
              ),
              const SizedBox(height: 25),
              inputField('Name', nameController),
              dropdownField(
                'Role',
                role,
                ['Passenger', 'Driver'],
                (value) => setState(() => role = value!),
              ),
              inputField('Pickup Location', pickupController),
              inputField('Destination', destinationController),
              inputField('Estimated Journey Distance (km)', distanceController, keyboardType: const TextInputType.numberWithOptions(decimal: true)),
              const Text(
                'Departure Date',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: selectDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  departureDate == null
                      ? 'Select Date'
                      : '${departureDate!.day}/${departureDate!.month}/${departureDate!.year}',
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Departure Time',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: selectTime,
                icon: const Icon(Icons.access_time),
                label: Text(
                  departureTime == null
                      ? 'Select Time'
                      : departureTime!.format(context),
                ),
              ),
              const SizedBox(height: 22),
              dropdownField(
                'Time Flexibility',
                flexibility,
                [
                  '0 minutes',
                  '15 minutes',
                  '30 minutes',
                  '45 minutes',
                  '60 minutes',
                ],
                (value) => setState(() => flexibility = value!),
              ),
              inputField(
                'Maximum Detour (km)',
                detourController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              dropdownField(
                'Ride Type',
                rideType,
                ['Car', 'Bike', 'Any'],
                (value) => setState(() => rideType = value!),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                child: Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        'Recurring Commute',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: const Text('Repeat this journey regularly on Serverpod cron'),
                      value: recurring,
                      onChanged: (value) {
                        setState(() => recurring = value);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: submitRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Select Vehicle & Estimate Price',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// VEHICLE SELECTION & PRICE ESTIMATION SCREEN
// --------------------------------------------------

class VehicleSelectionScreen extends StatefulWidget {
  final double distanceKm;
  final double detourKm;

  const VehicleSelectionScreen({
    super.key,
    required this.distanceKm,
    required this.detourKm,
  });

  @override
  State<VehicleSelectionScreen> createState() => _VehicleSelectionScreenState();
}

class _VehicleSelectionScreenState extends State<VehicleSelectionScreen> {
  VehicleOption selectedVehicle = PricingService.availableVehicles[0];
  int passengerCount = 3;

  @override
  Widget build(BuildContext context) {
    final pricing = PricingService.calculatePrice(
      vehicle: selectedVehicle,
      distanceKm: widget.distanceKm,
      detourKm: widget.detourKm,
      passengerCount: passengerCount,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Vehicle & Price Estimation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose Vehicle & Fare Model',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkColor),
            ),
            const SizedBox(height: 8),
            const Text(
              'Prices are calculated using kilometres travelled, base fares, and vehicle rates.',
              style: TextStyle(color: Colors.blueGrey),
            ),
            const SizedBox(height: 20),
            const Text('Select Vehicle Model', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: PricingService.availableVehicles.length,
                itemBuilder: (context, index) {
                  final vehicle = PricingService.availableVehicles[index];
                  final isSelected = vehicle.id == selectedVehicle.id;
                  return GestureDetector(
                    onTap: () => setState(() => selectedVehicle = vehicle),
                    child: Container(
                      width: 140,
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected ? primaryColor : const Color(0xFFE3EAF5),
                          width: 2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            vehicle.category == 'Bike' ? Icons.two_wheeler : Icons.directions_car,
                            color: isSelected ? Colors.white : primaryColor,
                            size: 28,
                          ),
                          const Spacer(),
                          Text(
                            vehicle.fullName,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : darkColor,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '₹${vehicle.pricePerKm.toInt()}/km',
                            style: TextStyle(
                              color: isSelected ? Colors.white70 : Colors.blueGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Text('Cost-Sharing Passengers:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    if (passengerCount > 1) setState(() => passengerCount--);
                  },
                  icon: const Icon(Icons.remove_circle_outline, color: primaryColor),
                ),
                Text('$passengerCount', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                  onPressed: () {
                    if (passengerCount < 6) setState(() => passengerCount++);
                  },
                  icon: const Icon(Icons.add_circle_outline, color: primaryColor),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Price Estimation Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkColor)),
                  const Divider(height: 24),
                  detailRow('Selected Vehicle', pricing['vehicleName']),
                  detailRow('Vehicle Category', pricing['vehicleCategory']),
                  detailRow('Base Fare', '₹${pricing['baseFare']}'),
                  detailRow('Distance (${pricing['distanceKm']} km)', '₹${pricing['distanceCharge']}'),
                  detailRow('Detour (${pricing['detourKm']} km)', '₹${pricing['detourCharge']}'),
                  detailRow('Additional Fees', '₹${pricing['additionalFees']}'),
                  const Divider(height: 24),
                  detailRow('Total Estimated Price', '₹${pricing['totalEstimatedPrice']}', isBold: true),
                  detailRow('Sharing Passengers', '${pricing['passengerCount']} persons'),
                  const Divider(height: 24),
                  Row(
                    children: [
                      const Text('Estimated Share per Passenger:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: primaryColor)),
                      const Spacer(),
                      Text(
                        '₹${(pricing['pricePerPassenger'] as double).toStringAsFixed(1)}',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: successColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MatchResultsScreen(pricing: pricing),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Find Matching Commuters',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget detailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(label, style: TextStyle(color: Colors.blueGrey, fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          const Spacer(),
          Text(value, style: TextStyle(color: darkColor, fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// MATCHING RESULTS SCREEN
// --------------------------------------------------

const List<Map<String, dynamic>> sampleCandidates = [
  {
    'id': 'RIDE_101',
    'name': 'Rahul Sharma',
    'role': 'Driver',
    'score': 96,
    'time': '08:30 AM',
    'pickup': 'Ameerpet',
    'destination': 'Gachibowli',
    'detour': '1.2 km',
    'reliability': 98,
    'reason': 'Excellent route overlap and departure time match.',
  },
  {
    'id': 'RIDE_102',
    'name': 'Priya Reddy',
    'role': 'Passenger',
    'score': 89,
    'time': '08:40 AM',
    'pickup': 'SR Nagar',
    'destination': 'Gachibowli',
    'detour': '2.5 km',
    'reliability': 94,
    'reason': 'Good route compatibility with flexible timing.',
  },
  {
    'id': 'RIDE_103',
    'name': 'Arjun Kumar',
    'role': 'Driver',
    'score': 82,
    'time': '08:15 AM',
    'pickup': 'Kukatpally',
    'destination': 'Gachibowli',
    'detour': '3.1 km',
    'reliability': 90,
    'reason': 'Suitable destination and reliable travel history.',
  },
];

class MatchResultsScreen extends StatefulWidget {
  final Map<String, dynamic> pricing;

  const MatchResultsScreen({super.key, required this.pricing});

  @override
  State<MatchResultsScreen> createState() => _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  bool isLoading = true;
  List<Map<String, dynamic>> candidates = [];

  @override
  void initState() {
    super.initState();
    loadMatches();
  }

  Future<void> loadMatches() async {
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      candidates = List<Map<String, dynamic>>.from(sampleCandidates);
      isLoading = false;
    });
  }

  Widget candidateCard(Map<String, dynamic> candidate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Color(0xFFEAF1FF),
                child: Icon(Icons.person, color: primaryColor, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(candidate['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                    Text(candidate['role'], style: const TextStyle(color: Colors.blueGrey)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F7EF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text('${candidate['score']}%', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: successColor)),
                    const Text('Match', style: TextStyle(fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          detailRow(Icons.access_time, 'Departure', candidate['time']),
          detailRow(Icons.location_on, 'Pickup', candidate['pickup']),
          detailRow(Icons.flag, 'Destination', candidate['destination']),
          detailRow(Icons.route, 'Estimated Detour', candidate['detour']),
          detailRow(Icons.verified_user, 'Reliability', '${candidate['reliability']}%'),
          detailRow(Icons.payments, 'Share Price', '₹${(widget.pricing['pricePerPassenger'] as double).toStringAsFixed(1)}/person'),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF1FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Why this match?', style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
                const SizedBox(height: 4),
                Text(candidate['reason'], style: const TextStyle(fontSize: 13, color: Colors.blueGrey, height: 1.4)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConfirmationScreen(
                      candidate: candidate,
                      pricing: widget.pricing,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Select Partner & Confirm Ride', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }

  Widget detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: const TextStyle(color: Colors.blueGrey, fontSize: 14))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Matching Results')),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: primaryColor))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Top Ranked Candidates', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkColor)),
                  const SizedBox(height: 8),
                  const Text('Evaluated using route overlap, departure time windows, detour limits, and reliability scores.', style: TextStyle(color: Colors.blueGrey)),
                  const SizedBox(height: 20),
                  ...candidates.map(candidateCard),
                ],
              ),
            ),
    );
  }
}

// --------------------------------------------------
// CONFIRMATION, CANCELLATION & BACKUP SCREEN
// --------------------------------------------------

const List<Map<String, dynamic>> backupCandidates = [
  {
    'id': 'BACKUP_101',
    'name': 'Sneha Reddy',
    'role': 'Driver',
    'score': 94,
    'time': '08:35 AM',
    'pickup': 'Ameerpet',
    'destination': 'Gachibowli',
    'detour': '1.5 km',
    'reliability': 97,
    'reason': 'Strong route overlap and excellent reliability.',
  },
  {
    'id': 'BACKUP_102',
    'name': 'Kiran Kumar',
    'role': 'Driver',
    'score': 88,
    'time': '08:45 AM',
    'pickup': 'SR Nagar',
    'destination': 'Gachibowli',
    'detour': '2.0 km',
    'reliability': 93,
    'reason': 'Good departure time and route compatibility.',
  },
];

class ConfirmationScreen extends StatefulWidget {
  final Map<String, dynamic> candidate;
  final Map<String, dynamic> pricing;

  const ConfirmationScreen({
    super.key,
    required this.candidate,
    required this.pricing,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  late Map<String, dynamic> selectedCandidate;
  bool isCancelled = false;

  @override
  void initState() {
    super.initState();
    selectedCandidate = Map<String, dynamic>.from(widget.candidate);
  }

  Future<void> cancelRide() async {
    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel this ride?'),
          content: const Text('Are you sure you want to cancel? The system will instantly search for backup partners.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Keep Ride'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
              child: const Text('Cancel Ride'),
            ),
          ],
        );
      },
    );

    if (shouldCancel == true && mounted) {
      setState(() => isCancelled = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ride cancelled. Backup partners loaded automatically.')),
      );
    }
  }

  void selectBackup(Map<String, dynamic> candidate) {
    setState(() {
      selectedCandidate = Map<String, dynamic>.from(candidate);
      isCancelled = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${candidate['name']} selected as your new partner.')),
    );
  }

  Widget infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(color: Colors.blueGrey))),
          Text(value, style: const TextStyle(color: darkColor, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget backupCard(Map<String, dynamic> candidate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE3EAF5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Color(0xFFEAF1FF), child: Icon(Icons.person, color: primaryColor)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(candidate['name'], style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: darkColor)),
                    Text(candidate['role'], style: const TextStyle(color: Colors.blueGrey)),
                  ],
                ),
              ),
              Text('${candidate['score']}% Match', style: const TextStyle(fontWeight: FontWeight.bold, color: successColor)),
            ],
          ),
          const Divider(height: 20),
          infoRow(Icons.access_time, 'Departure', candidate['time']),
          infoRow(Icons.route, 'Detour', candidate['detour']),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => selectBackup(candidate),
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor, foregroundColor: Colors.white),
              child: const Text('Select This Backup Partner'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ride Confirmation & Management')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                isCancelled ? Icons.cancel_outlined : Icons.check_circle,
                size: 70,
                color: isCancelled ? Colors.red : successColor,
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                isCancelled ? 'Ride Cancelled' : 'Ride Successfully Confirmed!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: isCancelled ? Colors.red : successColor),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Partner & Vehicle Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: darkColor)),
                  const Divider(height: 24),
                  infoRow(Icons.person, 'Partner Name', selectedCandidate['name']),
                  infoRow(Icons.badge, 'Role', selectedCandidate['role']),
                  infoRow(Icons.directions_car, 'Vehicle', widget.pricing['vehicleName']),
                  infoRow(Icons.access_time, 'Departure Time', selectedCandidate['time']),
                  infoRow(Icons.location_on, 'Route', '${selectedCandidate['pickup']} ➔ ${selectedCandidate['destination']}'),
                  infoRow(Icons.payments, 'Total Price', '₹${widget.pricing['totalEstimatedPrice']}'),
                  infoRow(Icons.person_outline, 'Your Share', '₹${(widget.pricing['pricePerPassenger'] as double).toStringAsFixed(1)}'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (!isCancelled)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: cancelRide,
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancel Ride & Find Backup'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            if (isCancelled) ...[
              const Text('Available Backup Partners', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkColor)),
              const SizedBox(height: 12),
              ...backupCandidates.map(backupCard),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// PROFILE SCREEN
// --------------------------------------------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile & Reliability')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundColor: Color(0xFFEAF1FF),
              child: Icon(Icons.person, size: 50, color: primaryColor),
            ),
            const SizedBox(height: 14),
            Text(AppState.userName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: darkColor)),
            Text(AppState.userEmail, style: const TextStyle(color: Colors.blueGrey)),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: statCard('Completed Rides', '${AppState.completedRides}', successColor)),
                const SizedBox(width: 12),
                Expanded(child: statCard('Reliability Score', '${AppState.reliabilityScore}%', primaryColor)),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.phone, color: primaryColor),
                    title: const Text('Phone Number'),
                    subtitle: Text(AppState.userPhone),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.verified_user, color: successColor),
                    title: const Text('Serverpod Account Status'),
                    subtitle: const Text('Verified Commuter'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: Colors.blueGrey, fontSize: 13)),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// MY RIDES & HISTORY SCREEN
// --------------------------------------------------

class MyRidesScreen extends StatelessWidget {
  const MyRidesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Rides & History')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppState.rideHistory.length,
        itemBuilder: (context, index) {
          final ride = AppState.rideHistory[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                const CircleAvatar(backgroundColor: Color(0xFFEAF1FF), child: Icon(Icons.route, color: primaryColor)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ride['route'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('Partner: ${ride['partner']} • ${ride['date']}', style: const TextStyle(color: Colors.blueGrey, fontSize: 13)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(ride['price'], style: const TextStyle(fontWeight: FontWeight.bold, color: successColor, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(ride['status'], style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// --------------------------------------------------
// NOTIFICATIONS SCREEN
// --------------------------------------------------

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: AppState.notifications.length,
        itemBuilder: (context, index) {
          final notif = AppState.notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(backgroundColor: Color(0xFFEAF1FF), child: Icon(Icons.notifications, color: primaryColor)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notif['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(notif['body']!, style: const TextStyle(color: Colors.blueGrey, height: 1.4)),
                    ],
                  ),
                ),
                Text(notif['time']!, style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
}
