import 'package:flutter_test/flutter_test.dart';
import 'package:linq_smartmatch/services/haversine_service.dart';
import 'package:linq_smartmatch/services/pricing_service.dart';

void main() {
  group('Haversine Distance Tests', () {
    test('Calculates zero distance for identical coordinates', () {
      final distance = HaversineService.calculateDistance(17.3850, 78.4867, 17.3850, 78.4867);
      expect(distance, 0.0);
    });

    test('Calculates positive distance between Hyderabad and Secunderabad', () {
      // Hyderabad (17.3850, 78.4867) to Secunderabad (17.4399, 78.4983)
      final distance = HaversineService.calculateDistance(17.3850, 78.4867, 17.4399, 78.4983);
      expect(distance, greaterThan(5.0));
      expect(distance, lessThan(10.0));
    });
  });

  group('Pricing Engine Tests', () {
    test('Calculates correct total price and per passenger share', () {
      final vehicle = PricingService.availableVehicles.first; // Maruti Swift: Base 20, PerKm 12
      final breakdown = PricingService.calculatePrice(
        vehicle: vehicle,
        distanceKm: 15.0,
        detourKm: 2.0,
        passengerCount: 3,
        additionalFees: 10.0,
      );

      // Base: 20
      // Distance: 15 * 12 = 180
      // Detour: 2 * 12 = 24
      // Fees: 10
      // Total = 20 + 180 + 24 + 10 = 234
      // Per passenger (3) = 234 / 3 = 78
      expect(breakdown['baseFare'], 20.0);
      expect(breakdown['distanceCharge'], 180.0);
      expect(breakdown['detourCharge'], 24.0);
      expect(breakdown['totalEstimatedPrice'], 234.0);
      expect(breakdown['passengerCount'], 3);
      expect(breakdown['pricePerPassenger'], 78.0);
    });
  });
}
