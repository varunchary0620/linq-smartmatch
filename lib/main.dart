import 'package:flutter/material.dart';

void main() {
  runApp(const LinQApp());
}

const primaryColor = Color(0xFF246BFD);
const darkColor = Color(0xFF172B4D);
const backgroundColor = Color(0xFFF6F8FC);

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
      home: const HomeScreen(),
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
            const SizedBox(height: 20),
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
              'Find reliable travel partners and make your daily commute easier, cheaper and smarter.',
              style: TextStyle(color: Colors.blueGrey, height: 1.5),
            ),
            const SizedBox(height: 30),
            actionCard(
              context,
              Icons.search,
              'Find a Ride',
              'Discover the best matching ride partners.',
              primaryColor,
            ),
            const SizedBox(height: 16),
            actionCard(
              context,
              Icons.directions_car,
              'Offer a Ride',
              'Share your journey and connect with passengers.',
              Colors.green,
            ),
            const SizedBox(height: 30),
            const Text(
              'My Rides',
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
              child: const Column(
                children: [
                  Icon(
                    Icons.directions_car_outlined,
                    size: 45,
                    color: primaryColor,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'No rides yet',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Your upcoming rides will appear here.',
                    style: TextStyle(color: Colors.blueGrey),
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
                          'Intelligent Smart Matching',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 7),
                        Text(
                          'Our matching system considers routes, departure times, detours and reliability to recommend suitable travel partners.',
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
  final nameController = TextEditingController();
  final pickupController = TextEditingController();
  final destinationController = TextEditingController();
  final detourController = TextEditingController(text: '5');

  String role = 'Passenger';
  String flexibility = '15 minutes';
  String rideType = 'Car';
  DateTime? departureDate;
  TimeOfDay? departureTime;
  bool recurring = false;

  @override
  void dispose() {
    nameController.dispose();
    pickupController.dispose();
    destinationController.dispose();
    detourController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (date != null) setState(() => departureDate = date);
  }

  Future<void> selectTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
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
          if (label == 'Maximum Detour (km)') {
            final number = double.tryParse(value);
            if (number == null || number < 0) {
              return 'Enter a valid non-negative number';
            }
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
        initialValue: value,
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

    final departure = DateTime(
      departureDate!.year,
      departureDate!.month,
      departureDate!.day,
      departureTime!.hour,
      departureTime!.minute,
    );

    if (!departure.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a future departure time')),
      );
      return;
    }

    final rideRequest = <String, dynamic>{
      'userName': nameController.text.trim(),
      'role': role,
      'pickupName': pickupController.text.trim(),
      'dropName': destinationController.text.trim(),
      'pickupLatitude': null,
      'pickupLongitude': null,
      'dropLatitude': null,
      'dropLongitude': null,
      'departureTime': departure.toIso8601String(),
      'flexibilityMinutes': int.parse(flexibility.split(' ').first),
      'maxDetourKm': double.parse(detourController.text),
      'rideType': rideType,
      'recurring': recurring,
      'reliabilityScore': 100,
      'status': 'pending',
    };

    debugPrint('Ride Request: $rideRequest');

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MatchResultsScreen()),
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
                'Enter your travel details to find your best match.',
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
                      subtitle: const Text('Repeat this journey regularly'),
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
                    'Find Matching Rides',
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
// SAMPLE MATCH DATA
// --------------------------------------------------

const List<Map<String, dynamic>> sampleCandidates = [
  {
    'id': 'RIDE_101',
    'name': 'Rahul Sharma',
    'role': 'Driver',
    'score': 96,
    'time': '08:30 AM',
    'pickup': 'Miyapur',
    'destination': 'HITEC City',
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
    'pickup': 'Kukatpally',
    'destination': 'HITEC City',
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
    'pickup': 'JNTU',
    'destination': 'Gachibowli',
    'detour': '3.1 km',
    'reliability': 90,
    'reason': 'Suitable destination and reliable travel history.',
  },
];

// --------------------------------------------------
// MATCHING RESULTS SCREEN
// --------------------------------------------------


class MatchResultsScreen extends StatefulWidget {
  const MatchResultsScreen({super.key});

  @override
  State<MatchResultsScreen> createState() =>
      _MatchResultsScreenState();
}

class _MatchResultsScreenState extends State<MatchResultsScreen> {
  bool isLoading = true;
  String? errorMessage;
  List<Map<String, dynamic>> candidates = [];

  @override
  void initState() {
    super.initState();
    loadMatches();
  }

  Future<void> loadMatches() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Simulate a matching request for the frontend demo.
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      setState(() {
        candidates = List<Map<String, dynamic>>.from(
          sampleCandidates,
        );
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load matches. Please try again.';
        isLoading = false;
      });
    }
  }

  Widget detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.blueGrey,
                fontSize: 14,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget candidateCard(
    BuildContext context,
    Map<String, dynamic> candidate,
  ) {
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
                child: Icon(
                  Icons.person,
                  color: primaryColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      candidate['name'].toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      candidate['role'].toString(),
                      style: const TextStyle(
                        color: Colors.blueGrey,
                      ),
                    ),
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
                    Text(
                      '${candidate['score']}%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16834B),
                      ),
                    ),
                    const Text(
                      'Match',
                      style: TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          detailRow(
            Icons.access_time,
            'Departure',
            candidate['time'].toString(),
          ),
          detailRow(
            Icons.location_on,
            'Pickup',
            candidate['pickup'].toString(),
          ),
          detailRow(
            Icons.flag,
            'Destination',
            candidate['destination'].toString(),
          ),
          detailRow(
            Icons.route,
            'Estimated Detour',
            candidate['detour'].toString(),
          ),
          detailRow(
            Icons.verified_user,
            'Reliability',
            '${candidate['reliability']}%',
          ),
          const SizedBox(height: 14),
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
                const Text(
                  'Why this match?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  candidate['reason'].toString(),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.blueGrey,
                    height: 1.4,
                  ),
                ),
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
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Select Partner',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLoading() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: primaryColor),
          SizedBox(height: 20),
          Text(
            'Finding your best ride partners...',
            style: TextStyle(
              color: darkColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Checking routes, timing and reliability.',
            style: TextStyle(color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }

  Widget buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off,
            size: 65,
            color: Colors.blueGrey,
          ),
          const SizedBox(height: 15),
          const Text(
            'No matching rides found',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Try changing your departure time or route.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.blueGrey),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: loadMatches,
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 65,
            color: Colors.red,
          ),
          const SizedBox(height: 15),
          Text(
            errorMessage ?? 'Something went wrong.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: loadMatches,
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Matching Results'),
      ),
      body: isLoading
          ? buildLoading()
          : errorMessage != null
              ? buildError()
              : candidates.isEmpty
                  ? buildEmpty()
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your Best Matches',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: darkColor,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Here are your recommended travel partners.',
                            style: TextStyle(color: Colors.blueGrey),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            '${candidates.length} Matching Candidates',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 18),
                          ...candidates.map(
                            (candidate) =>
                                candidateCard(context, candidate),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Demo note: These are sample matches. '
                            'Live matches will come from the backend '
                            'after integration.',
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
    );
  }
}

// --------------------------------------------------
// BACKUP CANDIDATES (SAMPLE DATA)
// --------------------------------------------------

const List<Map<String, dynamic>> backupCandidates = [
  {
    'id': 'BACKUP_101',
    'name': 'Sneha Reddy',
    'role': 'Driver',
    'score': 94,
    'time': '08:35 AM',
    'pickup': 'Miyapur',
    'destination': 'HITEC City',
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
    'pickup': 'Kukatpally',
    'destination': 'HITEC City',
    'detour': '2.0 km',
    'reliability': 93,
    'reason': 'Good departure time and route compatibility.',
  },
  {
    'id': 'BACKUP_103',
    'name': 'Ananya Rao',
    'role': 'Passenger',
    'score': 84,
    'time': '08:20 AM',
    'pickup': 'JNTU',
    'destination': 'Gachibowli',
    'detour': '3.0 km',
    'reliability': 91,
    'reason': 'Suitable travel route and reliable history.',
  },
];

// --------------------------------------------------
// CONFIRMATION + CANCELLATION + BACKUP SCREEN
// --------------------------------------------------

class ConfirmationScreen extends StatefulWidget {
  final Map<String, dynamic> candidate;

  const ConfirmationScreen({
    super.key,
    required this.candidate,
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
          content: const Text(
            'Are you sure you want to cancel this ride confirmation?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Keep Ride'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Cancel Ride'),
            ),
          ],
        );
      },
    );

    if (shouldCancel == true && mounted) {
      setState(() => isCancelled = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ride cancelled. Backup partners are available.'),
        ),
      );
    }
  }

  void selectBackup(Map<String, dynamic> candidate) {
    setState(() {
      selectedCandidate = Map<String, dynamic>.from(candidate);
      isCancelled = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${candidate['name']} selected as your new partner.'),
      ),
    );
  }

  Widget infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 21),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.blueGrey),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: darkColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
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
              const CircleAvatar(
                backgroundColor: Color(0xFFEAF1FF),
                child: Icon(Icons.person, color: primaryColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      candidate['name'].toString(),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),
                    Text(
                      candidate['role'].toString(),
                      style: const TextStyle(color: Colors.blueGrey),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    '${candidate['score']}%',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF16834B),
                    ),
                  ),
                  const Text('Match', style: TextStyle(fontSize: 11)),
                ],
              ),
            ],
          ),
          const Divider(height: 24),
          infoRow(Icons.access_time, 'Departure', candidate['time'].toString()),
          infoRow(
            Icons.location_on,
            'Pickup',
            candidate['pickup'].toString(),
          ),
          infoRow(
            Icons.flag,
            'Destination',
            candidate['destination'].toString(),
          ),
          infoRow(Icons.route, 'Detour', candidate['detour'].toString()),
          infoRow(
            Icons.verified_user,
            'Reliability',
            '${candidate['reliability']}%',
          ),
          Text(
            candidate['reason'].toString(),
            style: const TextStyle(color: Colors.blueGrey, height: 1.4),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => selectBackup(candidate),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: const Text('Select This Partner'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ride Confirmation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Center(
              child: Icon(
                isCancelled ? Icons.cancel_outlined : Icons.check_circle,
                size: 76,
                color: isCancelled ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Text(
                isCancelled ? 'Ride Cancelled' : 'Ride Confirmed!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: isCancelled ? Colors.red : Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                isCancelled
                    ? 'Your previous ride selection has been cancelled.'
                    : 'Your travel partner has been selected successfully.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.blueGrey,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 26),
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
                  const Text(
                    'Selected Partner',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 27,
                        backgroundColor: Color(0xFFEAF1FF),
                        child: Icon(
                          Icons.person,
                          color: primaryColor,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selectedCandidate['name'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              selectedCandidate['role'].toString(),
                              style: const TextStyle(color: Colors.blueGrey),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${selectedCandidate['score']}% Match',
                        style: const TextStyle(
                          color: Color(0xFF16834B),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text(
                    'Ride Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkColor,
                    ),
                  ),
                  const SizedBox(height: 18),
                  infoRow(
                    Icons.access_time,
                    'Departure',
                    selectedCandidate['time'].toString(),
                  ),
                  infoRow(
                    Icons.location_on,
                    'Pickup',
                    selectedCandidate['pickup'].toString(),
                  ),
                  infoRow(
                    Icons.flag,
                    'Destination',
                    selectedCandidate['destination'].toString(),
                  ),
                  infoRow(
                    Icons.route,
                    'Estimated Detour',
                    selectedCandidate['detour'].toString(),
                  ),
                  infoRow(
                    Icons.verified_user,
                    'Reliability',
                    '${selectedCandidate['reliability']}%',
                  ),
                  infoRow(
                    Icons.confirmation_number,
                    'Ride ID',
                    selectedCandidate['id'].toString(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (!isCancelled)
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton.icon(
                  onPressed: cancelRide,
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('Cancel Ride'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            if (isCancelled) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEEE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Your previous ride has been cancelled. Choose an available backup partner below.',
                  style: TextStyle(color: Colors.red, height: 1.5),
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Available Backup Partners',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkColor,
                ),
              ),
              const SizedBox(height: 12),
              ...backupCandidates.map(backupCard),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Back to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
