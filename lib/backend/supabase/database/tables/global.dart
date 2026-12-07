import '../database.dart';

class GlobalTable extends SupabaseTable<GlobalRow> {
  @override
  String get tableName => 'global';

  @override
  GlobalRow createRow(Map<String, dynamic> data) => GlobalRow(data);
}

class GlobalRow extends SupabaseDataRow {
  GlobalRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GlobalTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  bool get condition => getField<bool>('condition')!;
  set condition(bool value) => setField<bool>('condition', value);

}
