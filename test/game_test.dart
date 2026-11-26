import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_kagit_oyma/oyun_kagit_oyma.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(kagitOymaConfig.title.length, 33);
    expect(kagitOymaConfig.tagline.length, 33);
    for (final s in kagitOymaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(kagitOymaConfig.gameId, kagitOymaId);
    expect(kagitOymaRules.gameId, kagitOymaId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(kagitOymaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: kagitOymaId, optionalMechanics: kagitOymaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(kagitOymaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
