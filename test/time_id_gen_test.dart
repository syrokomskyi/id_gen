import 'package:id_gen/id_gen.dart';
import 'package:test/test.dart';

void main() {
  group('generate', () {
    test('milliseconds', () {
      const gen = TimeIdGen(TimeIdType.milliseconds);
      final generated = <int>{};
      for (var i = 0; i < 1200; ++i) {
        final id = gen.next;
        expect(id, isNot(contains(generated)));
        generated.add(id);
      }
    });

    test('microseconds', () {
      const gen = TimeIdGen(TimeIdType.microseconds);
      final generated = <int>{};
      for (var i = 0; i < 1200; ++i) {
        final id = gen.next;
        expect(id, isNot(contains(generated)));
        generated.add(id);
      }
    });

    test('wall-clock regression remains strictly increasing', () {
      var now = DateTime.now().toUtc().add(const Duration(days: 1));
      final gen = TimeIdGen.withClock(clock: () => now);

      final first = gen.next;
      now = now.subtract(const Duration(minutes: 5));
      final second = gen.next;
      final third = gen.next;

      expect(second, greaterThan(first));
      expect(third, greaterThan(second));
    });
  });
}
