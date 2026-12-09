import 'package:flutter_test/flutter_test.dart';
import 'package:kas_kecil/models/view_state.dart';

void main() {
  test('ViewState awal loading', () {
    ViewState state = ViewState.loading;
    expect(state, ViewState.loading);
  });
  test('ViewState punya 4 nilai', () {
    expect(ViewState.values.length, 4);
    expect(ViewState.values, contains(ViewState.loaded));
    expect(ViewState.values, contains(ViewState.error));
    expect(ViewState.values, contains(ViewState.empty));
  });
}