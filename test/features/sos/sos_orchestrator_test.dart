import 'package:flutter_test/flutter_test.dart';
import 'package:roadsos/services/sos_orchestrator.dart';
import 'package:roadsos/domain/models/sos_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SosOrchestrator', () {
    late SosOrchestrator orchestrator;

    setUp(() {
      orchestrator = SosOrchestrator();
    });

    tearDown(() {
      orchestrator.dispose();
    });

    test('initial state is idle', () {
      expect(orchestrator.currentState.status, SosStatus.idle);
    });

    test('triggering SOS starts countdown', () async {
      await orchestrator.trigger();
      expect(orchestrator.currentState.status, SosStatus.countdown);
      expect(orchestrator.currentState.countdownSeconds, 15);
    });

    test('cancelling SOS returns to idle', () async {
      await orchestrator.trigger();
      await orchestrator.cancel();
      expect(orchestrator.currentState.status, SosStatus.idle);
    });
  });
}
