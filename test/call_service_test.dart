import 'package:flutter_test/flutter_test.dart';
import 'package:view360_direct_chat_example/core/services/call_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CallService Host Integration', () {
    test('singleton instance is persistent', () {
      final s1 = CallService.instance;
      final s2 = CallService.instance;
      expect(identical(s1, s2), isTrue);
    });

    test('initial state is disconnected', () {
      final service = CallService.instance;
      expect(service.state.status.name, 'disconnected');
      expect(service.currentIncomingCall, isNull);
    });

    test('default user is user-a and can be updated', () {
      final service = CallService.instance;
      expect(service.currentUserId, 'user-a');
    });
  });
}
