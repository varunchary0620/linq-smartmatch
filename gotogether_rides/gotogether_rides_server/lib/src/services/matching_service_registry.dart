import 'matching_service.dart';
import 'stub_matching_service.dart';

/// SINGLE SWAP POINT for the matching engine.
///
/// Member 2: replace StubMatchingService() with your real implementation
/// (e.g. RealMatchingService()), keeping the MatchingService interface
/// unchanged. No other file should need to change.
class MatchingServiceRegistry {
  MatchingServiceRegistry._();

  static final MatchingService instance = const StubMatchingService();
}
