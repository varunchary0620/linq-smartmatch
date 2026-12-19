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
