import 'dart:math' as math;

const double earthRadiusKm = 6371.0088;

double _rad(double deg) => deg * math.pi / 180.0;

/// Straight-line (great-circle) distance in km. NOT road distance.
double haversineKm(double lat1, double lon1, double lat2, double lon2) {
  final dLat = _rad(lat2 - lat1);
  final dLon = _rad(lon2 - lon1);
  final s1 = math.sin(dLat / 2);
  final s2 = math.sin(dLon / 2);
  final a = s1 * s1 + math.cos(_rad(lat1)) * math.cos(_rad(lat2)) * s2 * s2;
  final c = 2 * math.asin(math.sqrt(math.min(1.0, a)));
  return earthRadiusKm * c;
}

/// Initial bearing from point 1 to point 2, degrees in [0, 360).
double bearingDeg(double lat1, double lon1, double lat2, double lon2) {
  final dLon = _rad(lon2 - lon1);
  final y = math.sin(dLon) * math.cos(_rad(lat2));
  final x = math.cos(_rad(lat1)) * math.sin(_rad(lat2)) -
      math.sin(_rad(lat1)) * math.cos(_rad(lat2)) * math.cos(dLon);
  final deg = math.atan2(y, x) * 180.0 / math.pi;
  return (deg + 360.0) % 360.0;
}

/// Smallest angle between two bearings, 0..180.
double angleDiffDeg(double a, double b) {
  final d = (a - b).abs() % 360.0;
  return d > 180.0 ? 360.0 - d : d;
}

/// Distance in km from point P to the segment A-B (city-scale flat approximation).
double distanceToSegmentKm(double pLat, double pLng, double aLat, double aLng,
    double bLat, double bLng) {
  final kx = 111.32 * math.cos(_rad(aLat));
  const ky = 110.574;
  final px = (pLng - aLng) * kx;
  final py = (pLat - aLat) * ky;
  final bx = (bLng - aLng) * kx;
  final by = (bLat - aLat) * ky;
  final len2 = bx * bx + by * by;
  if (len2 == 0) return math.sqrt(px * px + py * py);
  final t = math.max(0.0, math.min(1.0, (px * bx + py * by) / len2));
  final dx = px - t * bx;
  final dy = py - t * by;
  return math.sqrt(dx * dx + dy * dy);
}
