import 'package:flutter_test/flutter_test.dart';
import 'package:testing_nurse/backend/supabase/database/tables/questionnaire.dart';

void main() {
  test('synthetic quiz row maps four options and answer', () {
    final row = QuestionnaireRow({
      'uuid': 'demo',
      'number': 1,
      'question': '1 + 1?',
      'aa': '2', 'bb': '1', 'cc': '3', 'dd': '4',
      'answer': 1,
    });
    expect(row.number, 1);
    expect(row.answer, 1);
    expect(row.aa, '2');
    expect(row.dd, '4');
  });
  test('question row permits missing optional answer', () {
    expect(QuestionnaireRow({'uuid': 'demo'}).answer, isNull);
  });
}
